Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498542;
	b=1hRI6JbImEoxbo8UrqK/U3t0O/KiCXZ6YSCA6Apn33WhhaWFHVCog99G60FlYxkJDnJP
	 fbsTNMHQke2WP+ZRJqNdwIzpzBWuoZD1LptLAMvsP5bEg9VqSqh8YZHBQV4nxhumsMEFV
	 GTGAHl8IFq8B7URGktQG35SolJ+He8lW4qokbNS0Qr5+4Tph4bH79Lo/F1q2TAmyZyHe9
	 datC8eKy8w/j/SBJPJl0nyDOh5IGRjUbFvQ2Tga4txl62vbQyab9ljBdPgF1/4r2eg2dc
	 4VnmmajINA1RfGXdyCczMbtjpKnfcZSf6P18TBvya9jzOmiRn9QmpBMv7KwojX3h7uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
	b=Kr1v9BQaW8DyebxICVgP5qlS5vLl62XFjI69PF0HOI8ASESU458nFjuh80NNAHRQ7XWC
	 oQJccKuqBxoTNkQp1808FhKvsQQVnvOteRykSiAzt8dQd+1uywBCQ1DaVe3hVDswqpsy7
	 /wP9n84LCES4hh/TWrgobHoBNaPYD24jfUwYIhzxOxa3tqnVhPwOU+iLmuoG7VUfptGs+
	 ps2CsCCq9heWSFouqzRM5SxMGNmoN0WUa2ZFAc5Uyo+T9w1PNoh/iXZd0t40kij8BnPf2
	 BUpCHYeL9vrNYdGezEddxGARG0JJPVZt8b254EK0raSjn3hTpSx6VES5MTQxw97EbdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5D8606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 09:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A5D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=lrfEBraY
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02426c82cso5310701fa.3
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 01:09:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498540; cv=none;
        d=google.com; s=arc-20260327;
        b=bypKrCruGpC59RyY/CzwWOExi2q2DlxJyj2gQcmH1nCRQ+s+cZkx5dN/0fGipDn/u4
         paSHtRULqmx3IkSQSEKAm3nrmzZa8rM6Tgv8OAf0Fj9jc/LNhiYicYAiOzdD/Nhty3yD
         g1Lj/JLRy6NMtuNArzON8UdCq8Z6rvAsGpYQOwjFi9tN343GZJCinHvl7hJQmyNNwamt
         cFHbcu+Uq5257IzUQ6fIVp1Y2sSCQ9z0cc42DrVcaQC1CeYWSfDDgNLHxbp09c3x1xpD
         XD0IMSB41aIHvWP+/LjZmzerLHVBbg2RvEgZsNXnVgL8KryEjQDqSKnmPUdWQtcRjLW/
         LeiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        fh=so7ZX5X5IsEfDV/3EY75GrN0DriuaLfVKJAcnCU7OGE=;
        b=YdaTIBotzZ1aBRy7tZvJFeTmqlhT9ykJVEaHVUAXXcT8wFS+qqeIxBSZAx/GjSnx25
         SVDlRQgUtXQYcoog8W1RCPqicESgT8gqE9ejkYNueOMp4nxLnLP/ZsMAoQ1F4ZPhGg8G
         tCKl8YIeDp6Ntf2BPlcq/vm+9zvOpW/orx3zvk6mB0hoK+QwrrRPFkDIVPvR1vAajRdk
         nGU8CHMuahYamGawd3i/TwQJZTDa9ql++HCqe0TlKLEOxZ4z1IZAEPdtoC7POKaVADVB
         EsCh0gAtHiFFiPhIcgXeucrzE/zqsWjuu5mXXuKkVpgeee8be248OcWy7VsICk+bdVFm
         tSuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498540; x=1798103340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=lrfEBraYiqlhEm0Be4Lz+OfEptuIGCBOm8LxUFjg/ReVpq9Dn9bbnKpXbl6GDwlbAo
         io4uVhDXMYlY98dUoR8fh1V6b3A1B6T3Os39lJHAWknRI1bWzKwj40Eq0f7GlBclB1Ml
         j/7TNTbcM/z2MeKBbzozapE3u1PqIAbunrB5L56OA0wtYlqtWiaE4CTASTJ85FCCERbU
         +FVURMO8aeR1gC68OulzkYAKL2IbGW7C9db8vwMBA2CDS/EN7FZjtQKpFzd7riVCfYNR
         rxPwMQ9WBM1dCj3/DF/3cthRPsM/mMlEtvziNsDCFVFJ9ETThFtBKEKCITyPkq0DXg/m
         nhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498540; x=1798103340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21ogcpTsvoI4dI+ff538MRUZ4KD6gfsjT5uvXHvxvzk=;
        b=W7M64GnzhlmJZs13lCPSIK5NhN9uZG/iaR1wCtIA5IDKDw3so5Fi/XqekNXff1yUJB
         zCmRiwb3/aRx1csziGMfGahIX7eSooWDBuocKlr9OZt5IR+AUcdjGECQwrGRSmnGEQFM
         XDsd+ik320w11E/rp0PSBngX7gQsqPIpyWGUzJT1z2nzzTWFbV7TZnJz9adWL7atVSPv
         eCdfQIKLdKVBe8X/IUmOSz9WEUP8pQhQtBmITm3CCk8382dzSw82qqmzEkqIkrasmrK6
         oJGIH2I+2Z57XYGZ8f7Hf45bJnzRFyqzF/H5QHKGmCqiQEjYhqCV7SUX9e1T8xH6lRSa
         Pdog==
X-Forwarded-Encrypted: i=1; AL+hErE4Pm4xl+JHwLo4ldZ8+407BY+Y+gqgXqF9ru1rbhkX7Rdxf4s0f2Mih5oeRdcSbi5LPTZQIsiHZP1nFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEu+lqhUabZDkLdK7ciZnGX5gHWdzq8Nn/x0+SNekPzyPKcCepx
	l41bLm6BuxLZvMFGc/eXrL9+NkUr9pMO2wXebESzNY09EUw4/wds9jEBJUooc4gl8kJI5gkZI4B
	wF6k/II0458sjNY4wN63VKCqGq9JoVkr68k1r6LbDFA==
X-Gm-Gg: AZFdTZdMg7H2MXpnIdlk+Y391dRK1HAe9N0K1gaua9YA1kgcuXKbMXupv+bHKfeSx23
	Uel4sVgs1E2MSkPoMWhPUOWnSuwBwEghbLwc7xvH5ijDRfLlu+ze1WFnupdka0BkZ8TrOMz1//7
	7YeP5XI35EFai0Kw9KzTJNS+yfmuxI7UB6C9vnpv5ETKREDQPXukP+aNT5ZWwVcGyKvBl/X1lk2
	8y4LlLWk35Q41p+/XDXvxZ9FLjEoTGl435UzuubQ8MNSjRjAgNXWUoJuG1panFBlD+IEmlr+i+i
	e9PP3iKG+D3vrZJOGMluB80dE1j+BbFDm6gokeqh8mHgJl0Y4pXc16AJMFsH+sX92TwaiipemTD
	tR/IfSHSlT1Q+ivNZBw0O0lAw6ixXnBdAunk1Vactf3Sz2Imfe8Nb82RZsA==
X-Received: by 2002:a05:6512:32c9:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c55aef5a36mr326131e87.18.1797498540661; Thu, 17 Dec 2026
 01:09:00 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <20261216161551.1120431-2-admin@hifiphile.com> <2026121645-exterior-gents-8e58@gregkh>
In-Reply-To: <2026121645-exterior-gents-8e58@gregkh>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:08:49 +0100
X-Gm-Features: Aa3M54pj6oAuckr01HSKvwUEx0hmp7KEvsOaez7EG6B1X7T9O1Ta-dNbEKCUbek
Message-ID: <CA+GyqeYW3caO32j5qRqyAsz4FvoDiFz=Hz+fTfJ3dGXhud_Eqg@mail.gmail.com>
Subject: Re: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 05:25:03PM +0100, Greg Kroah-Hartman wrote:
> On Wed, Dec 16, 2026 at 05:15:51PM +0100, Zixun LI wrote:
> > Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
>
> A 10 year old issue, isn't really a regression :)

I agree.

> > + rcu_read_lock();
>
> Why this lock?
>
> > + for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
> > + trigger = &kbd_led_triggers[i];
> > +
> > + list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
> > + trig_list) {
>
> why rcu?  For an LED?  Are you sure?

I admit VT keyboard is not my strength.

It copied how led_trigger_event() walks a trigger's LEDs, as
trig->led_cdevs is an RCU list.

Dmitry explained that setting every keyboard is the VT's design, I'll
test his patch based on K_OFF mode.

thanks,
Zixun
