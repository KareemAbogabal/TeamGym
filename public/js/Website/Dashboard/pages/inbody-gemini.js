/**
 * Gemini-based InBody extraction.
 *
 * Keeps the same upload handler, preprocessing, sheet detection and box
 * animation as the Tesseract pipeline (Inbody-coordinates.js); only the
 * element extraction is delegated to the Gemini vision model through the
 * server endpoint POST /inbody-gemini (the API key stays server-side).
 */
async function runGemini() {
  if (!currentFile) return;
  statusEl.textContent = "تحضير الصورة...";
  let animController = null;
  try {
    const canvases = await preprocessToCanvas(currentFile, 3, true);
    const rawCanvas = canvases.rawCanvas;

    window.__sheet_bounds = detectSheetBounds(rawCanvas);
    window.__rawBoxTextsForDebug = {};

    const boxes = {
      WEIGHT_ORIG, TBW_ORIG, PROTEIN_ORIG, FAT_MASS_ORIG, BMI_ORIG, PBF_ORIG, SMM_ORIG, KCAL_ORIG,
      ORIG_LEAN, LEFT_ARM_LEAN_ORIG, RIGHT_ARM_LEAN_ORIG, LEFT_LEG_LEAN_ORIG, RIGHT_LEG_LEAN_ORIG,
      ORIG_FAT, LEFT_ARM_FAT_ORIG, RIGHT_ARM_FAT_ORIG, LEFT_LEG_FAT_ORIG, RIGHT_LEG_FAT_ORIG,
      TRUNK_FAT_ORIG,
    };

    // Same animation as the OCR pipeline.
    showDebugOverlay(rawCanvas, boxes, window.__rawBoxTextsForDebug, null, { maxWidth: 900, showWords: false });
    animController = startBoxVisualAnimation(rawCanvas, boxes, window.__rawBoxTextsForDebug, null, { maxWidth: 900 });

    statusEl.textContent = "Gemini يستخرج العناصر...";
    const token = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';
    const formData = new FormData();
    formData.append('img', currentFile);
    const res = await fetch('/inbody-gemini', {
      method: 'POST',
      headers: { 'Accept': 'application/json', 'X-CSRF-TOKEN': token },
      body: formData,
    });
    const json = await res.json().catch(() => ({}));
    if (!res.ok || json.status !== 'ok') {
      throw new Error(json.message || 'Gemini extraction failed');
    }
    const data = json.data || {};

    // Reveal the extracted values on the animated boxes.
    const textMap = {
      WEIGHT_ORIG: data.weight_kg,
      TBW_ORIG: data.water_l,
      PROTEIN_ORIG: data.protein_kg,
      FAT_MASS_ORIG: data.fat_mass_kg,
      BMI_ORIG: data.bmi,
      PBF_ORIG: data.pbf_percent,
      SMM_ORIG: data.smm_kg,
      KCAL_ORIG: data.kcal,
      LEFT_ARM_LEAN_ORIG: data.left_arm_lean_kg,
      RIGHT_ARM_LEAN_ORIG: data.right_arm_lean_kg,
      LEFT_LEG_LEAN_ORIG: data.left_leg_lean_kg,
      RIGHT_LEG_LEAN_ORIG: data.right_leg_lean_kg,
      LEFT_ARM_FAT_ORIG: data.left_arm_fat_kg,
      RIGHT_ARM_FAT_ORIG: data.right_arm_fat_kg,
      LEFT_LEG_FAT_ORIG: data.left_leg_fat_kg,
      RIGHT_LEG_FAT_ORIG: data.right_leg_fat_kg,
    };
    Object.entries(textMap).forEach(([key, value]) => {
      if (value !== null && value !== undefined) window.__rawBoxTextsForDebug[key] = String(value);
    });

    // Fill the same metric targets as the OCR pipeline.
    weight.innerHTML = data.weight_kg ?? 0;
    bmi.innerHTML = data.bmi ?? 0;
    pbf.innerHTML = data.pbf_percent ?? 0;
    smm.innerHTML = data.smm_kg ?? 0;
    kcal.innerHTML = data.kcal ?? 0;
    tbw.innerHTML = data.water_l ?? 0;
    bodyFat.innerHTML = data.fat_mass_kg ?? 0;
    protein.innerHTML = data.protein_kg ?? 0;

    rightArmLean.innerHTML = data.right_arm_lean_kg ?? 0;
    leftArmLean.innerHTML = data.left_arm_lean_kg ?? 0;
    rightLegLean.innerHTML = data.right_leg_lean_kg ?? 0;
    leftLegLean.innerHTML = data.left_leg_lean_kg ?? 0;
    rightArmFat.innerHTML = data.right_arm_fat_kg ?? 0;
    leftArmFat.innerHTML = data.left_arm_fat_kg ?? 0;
    rightLegFat.innerHTML = data.right_leg_fat_kg ?? 0;
    leftLegFat.innerHTML = data.left_leg_fat_kg ?? 0;

    // Persist the extracted values exactly like the OCR pipeline does.
    const lineages = {
      weight: data.weight_kg,
      BMI: data.bmi,
      PBF: data.pbf_percent,
      SMM: data.smm_kg,
      kcal: data.kcal,
      water: data.water_l,
      fat_mass: data.fat_mass_kg,
      protein: data.protein_kg,
      left_arm_lean: data.left_arm_lean_kg,
      right_arm_lean: data.right_arm_lean_kg,
      right_leg_lean: data.right_leg_lean_kg,
      left_leg_lean: data.left_leg_lean_kg,
      left_arm_fat: data.left_arm_fat_kg,
      right_arm_fat: data.right_arm_fat_kg,
      right_leg_fat: data.right_leg_fat_kg,
      left_leg_fat: data.left_leg_fat_kg,
    };
    for (const [key, value] of Object.entries(lineages)) {
      if (value === null || value === undefined || value === '' || isNaN(Number(value))) continue;
      try {
        await fetch('/lineage', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', 'X-CSRF-TOKEN': token },
          body: JSON.stringify({ name: key, lineage: value }),
        });
      } catch (err) {
        console.error('Send failed:', err);
      }
    }

    statusEl.textContent = "انتهى — تم استخراج العناصر بواسطة Gemini";

    // Same image-upload save step as the OCR pipeline.
    const img = new FormData();
    img.append('img', currentFile);
    try {
      const imgRes = await fetch('/save-img', {
        method: 'POST',
        headers: { 'X-CSRF-TOKEN': token },
        body: img,
      });
      if (!imgRes.ok) {
        console.error('Failed to save image', imgRes.status);
      }
    } catch (imgErr) {
      console.error('Error saving image:', imgErr);
    }
    if (window.TeamGymNotify) {
      window.TeamGymNotify({ type: 'success', message: 'saved-successfully' });
    }
    btnShowImgInBody.classList.add("show-button-img");
    setTimeout(() => { window.location.reload(); }, 1500);
  } catch (err) {
    console.error(err);
    statusEl.textContent = "خطأ: " + (err.message || err);
  } finally {
    if (animController) animController.stop();
  }
}
