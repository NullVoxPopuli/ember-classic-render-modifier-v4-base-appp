import pageTitle from 'ember-page-title/helpers/page-title';
import { tracked } from '@glimmer/tracking';
import { fn } from '@ember/helper';
import { on } from '@ember/modifier';
import { didUpdate } from '@ember/render-modifiers';

class Foo {
  @tracked foo = 2;

  setFoo = (_element, num) => {
    console.log(num);
    this.foo = num;
  };
}

class State {
  @tracked to = 3;
  increment = () => this.to++;
}

const state = new State();
const foo = new Foo();

<template>
  {{pageTitle "MyEffectfulAppRepro"}}

  {{outlet}}

  {{foo.foo}}

  <div {{didUpdate foo.setFoo state.to}}>
  </div>

  <hr />

  <button {{on "click" state.increment}}>
    increment
  </button>
</template>
