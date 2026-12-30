<section class="section-3">
    <div class="title">{{ __('article.section3_title') }}</div>
    <div class="cards">
      @foreach ($articles as $article)
        <a href="#article-{{ $article['slug'] }}" class="card" data-article="{{ $article['slug'] }}">
          <img src="{{ $article['image'] }}" alt="{{ $article['title'] }}">
          <p class="title">{{ $article['title'] }}</p>
          <p class="text">{{ $article['excerpt'] }}</p>
          <span class="read-more">{{ __('article.read_more') }} →</span>
        </a>
      @endforeach
    </div>
  </section>
