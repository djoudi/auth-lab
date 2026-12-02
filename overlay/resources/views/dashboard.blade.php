@extends('layout')
@section('content')
<h1>Bienvenue {{ auth()->user()->name }}</h1><p>{{ auth()->user()->email }}</p>
<p><code>Auth::check()</code> : {{ Auth::check() ? 'true' : 'false' }}</p>
<p><code>Auth::guest()</code> : {{ Auth::guest() ? 'true' : 'false' }}</p>
<p><code>Auth::id()</code> : {{ Auth::id() }}</p>
<p>Cette page est protégée par le middleware <code>auth</code>.</p>
<form method="POST" action="{{ route('logout') }}">@csrf<button>Déconnexion</button></form>
@endsection
