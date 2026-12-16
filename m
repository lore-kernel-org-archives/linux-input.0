Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445787;
	b=kKkvqs772YnvX2FWkhrb99iLtb10ynlPdarO+yLzcdOnVuc4rMPBBvjjetka/u/fq7K0
	 kOXal7ax9q/869wnwi2aBY0NZ+wqdFJbayHeAuqfXngsk75r9jM3mlkqNJGmoEDqG8Yxj
	 650HsNobjwW4+hfQ/EuV5V0eU5TDRf5JZDvfdDAQPwyg9XNkMLcORdIH+wJvRBij0lCuP
	 kSjC1dE7egTrhPxEQZAFEPlAdAOZHraeKswb/qb7FgXx0HH+J797zGuvEmPGK0rPr2qKn
	 c6jV9M/PTKT9LRLVLtcvodvIG7f/9Q4VdGKT9MFCPJshgFglIwhPT8M2LuRucP+7QMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445787;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2YoyD/xJi5IdQhxqNWppD/7UjUXNh3lCuH4mpmVD77g=;
	b=Epbx2ABJlvLe+EPJVhrefK66GAAsnnNlAhN3lZwTXa1MN7r0SlpaB8V7U5Iv5S8Uu1do
	 MiOv/FSA9xWo8SbKGKfdNwqGQnAKttfF95smOFWt1wM1tiXyR1N8PAbat1fj+3ZNCk2fM
	 M+C8Evp4jj2kxd+iv0mNF1OwrR0nbFhdpWbtJenMlH/4RCsXpstFvPZEvGt8Qw3Gm+Uta
	 V/7xX8D9Riyvl9IFw9grIIg+m46zQY41saF8mL0gAsORIKAh15/O1nRJ2SGCmnpc68tMe
	 nVBrMY32N2DJZCSbjpC/Gsek/7b08gf7EYch0RCERdQeQpLII/LV++phn8EsbpkK8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YM1qDc1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679AB606A31D;
	Wed, 16 Dec 2026 18:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YM1qDc1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3481F00936;
	Wed, 16 Dec 2026 18:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445787;
	bh=2YoyD/xJi5IdQhxqNWppD/7UjUXNh3lCuH4mpmVD77g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YM1qDc1R2WvmuQtMZcPXZiNbL5X4jsk09T8J/mu4WKLuhospEQmNoK8qr1a7U6FkZ
	 tS1XR3O8rFU+9ubVeHxIugIl+ppEfX8EKNz9qfcXcSngxXWqoqgRQ+Yk+TFa/e3qhs
	 puwSTJKETrc3H7A9g/IoOKx53TMdcAX7czjduWPk=
Date: Wed, 16 Dec 2026 17:25:03 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Zixun LI <admin@hifiphile.com>
Cc: Jiri Slaby <jirislaby@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org, linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being
 started
Message-ID: <2026121645-exterior-gents-8e58@gregkh>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
 <20261216161551.1120431-2-admin@hifiphile.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216161551.1120431-2-admin@hifiphile.com>

On Wed, Dec 16, 2026 at 05:15:51PM +0100, Zixun LI wrote:
> kbd_start() is called by the input core when a keyboard is connected,
> uninhibited, or released by a process that grabbed it, to set that
> keyboard's LEDs to the VT state. Before commit 5235552273e6
> ("tty/vt/keyboard: define LED triggers for VT LED states") it did so for
> that keyboard only. Since that commit, with CONFIG_INPUT_LEDS and
> CONFIG_LEDS_TRIGGERS, kbd_update_leds_helper() ignores its handle and
> fires the kbd-* LED triggers, so the LEDs of every keyboard are set to
> the VT state.
> 
> This breaks the LEDs under a display server (X.org or a Wayland
> compositor), which drives the LEDs itself. When its lock state differs
> from the VT's, typically NumLock on in the session and off on the VT,
> connecting a keyboard or ending a grab on one turns the NumLock LED of
> every other keyboard off while NumLock stays on. The display server does
> not write the LEDs again until its own state changes.
> 
> Set only the LEDs whose class device belongs to the started input
> device, walking the triggers' LED lists as led_trigger_event() does.
> kbd_led_trigger_activate() still sets a keyboard's LEDs when they attach
> to a trigger, and kbd_propagate_led_state() still updates every keyboard
> when the VT state changes.
> 
> Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")

A 10 year old issue, isn't really a regression :)

> Cc: stable@vger.kernel.org
> Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
> Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Cc: Lee Jones <lee@kernel.org>
> Cc: Pavel Machek <pavel@kernel.org>
> Signed-off-by: Zixun LI <admin@hifiphile.com>
> ---
> Tested on the base commit below in QEMU, with uinput keyboards A, B and
> C, the VT NumLock off and on, and A's NumLock LED set to the opposite of
> the VT's (test program in the reply to the bug report):
> 
>                           before          after
>   grab release on B       A rewritten     A kept, B = VT
>   keyboard C connected    A rewritten     A kept, C = VT
>   VT NumLock toggled      A, C follow     A, C follow
> 
> Also tested with Xorg 21.1.26 (xf86-input-libinput) driving A.
> 
>  drivers/tty/vt/keyboard.c | 28 ++++++++++++++++++++++++++--
>  1 file changed, 26 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
> index 51d6d4251..d3a847d22 100644
> --- a/drivers/tty/vt/keyboard.c
> +++ b/drivers/tty/vt/keyboard.c
> @@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int old_state,
>  	}
>  }
>  
> +/*
> + * Set the LEDs of the keyboard behind @handle, and only those: the LEDs of
> + * the other keyboards may be driven by someone else (a display server) and
> + * must not be reset to the VT state when this one is started.
> + */
>  static int kbd_update_leds_helper(struct input_handle *handle, void *data)
>  {
>  	unsigned int led_state = *(unsigned int *)data;
> +	struct kbd_led_trigger *trigger;
> +	struct led_classdev *led_cdev;
> +	int i;
>  
> -	if (test_bit(EV_LED, handle->dev->evbit))
> -		kbd_propagate_led_state(~led_state, led_state);
> +	if (!test_bit(EV_LED, handle->dev->evbit))
> +		return 0;
> +
> +	rcu_read_lock();

Why this lock?

> +	for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> +		trigger = &kbd_led_triggers[i];
> +
> +		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> +					trig_list) {

why rcu?  For an LED?  Are you sure?

thanks,

greg k-h
