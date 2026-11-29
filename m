Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994283;
	b=IR53OBUSltw6vBuTTKkS2uO1kYegBrzKc8JCugMnBQYu0Bm0K2rnah6MNxX6x8yhREos
	 LqTzrft9FgvdHsanzMRmN70l6IXwZ1rpImWi1hHpfCWGa108Nd54eI87xGPXtxUVJxj7g
	 M21SiJ4ZgR6nmVE3PHZmnwRMRK4RkgPwp56QWUR+IPcYzhPCFge3WgFdpi6UKVi5I4ZM4
	 z4do6bpc1/8tPGw+hVBBuTMZs4mQDESjIaW3Eacd+j7qCJXwdlvremN0SWT0vyFNmNHWU
	 vwrS9zo/SGy2MwnUYJIyj4rPukq7adbO4lZseixcgE0O94b1j/4MKBOM/JHNaztt6kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994283;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	b=AM533BryFD6qApab69k2RpcxPpi4q7vvI++TXLD32pEuV9rZPJdNzVD+vjfLoHF9wLtX
	 06M0uAsQyA3G6F9XKyIy+rYgZNwq+hOFxbX8IkQn5p5JbaiTMGXA3rxdnS6a8AE8bgDD0
	 mHU4DDKMw9gTvNyReKVwu1GUjcOkzB56z9H+rhlePjLQOPMI9rTI272UfAryUhMAAaIxY
	 bI3Hd01cgqD4KbGR6Bk3Eywu7ikF6j5Y7IivBgjOSCWeyzGPtNX0Q+Pi5TO9UNfZGNe8L
	 FPPbV+CO0nk80mGPgBW2HlMa/Ss4aYLWMdgFloozBeX/7lhi8e3uu0FkcxjwcnYFs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD18606A31C
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3C11F0089B
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994283;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fPSAz3RTSaqXbUy1rRJSrey2Gj5+CMRzsUnIrmXuj7xfrBorICXBG4qydO91GZpLn
	 mi75NSHa9h5+qK7Ncw0MtvsTNeVSLxeQVRlry/W9G0mealEmcqOoPHW1L1fCcMYluz
	 8XECSloF2F3euCMEvzzI7VgTnfdA4B+Iyytd479Gen9DK81uGkmAPvCtDGrXn3LI0N
	 X+XgYGsxda318QVRNDtXJNhibOkzK41AwuPOxsunBbZS+NgESrCDY0B6iEGwtlGDlf
	 DlNJ15ieWF8GUcFemMMmjpv29G4EH8Kp1V2AVoNeFaXZHwQPbmOcxro65xSsPLECZK
	 A13yTWeMHKWTg==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so93984971fa.3
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 15:18:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGmlN8YCw32hvGcoU2tlJHC49fMxeOZPdPvvIGG19BykdZAT6RsT5WATlcD1FtmqsMfIwhZjYm0sEpdiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8hwitt5ebMi+KVKE3k51zZDYmspDYzoI/ldaNBLeSvyPrdYnEC
	3Vw+qIVLNtlbmZR2oyQV56kuhaf9lPcAIOA7OxfiEz7bXsVc+PZYZa0UTX50daVLW1gMr1op2g7
	U/ZKxxqFEQudqPPQf9ocKzou6oVv4IpQ=
X-Received: by 2002:a05:6512:b07:b0:5bf:b6e9:7d58 with SMTP id
 2adb3069b0e04-5c1bc8661e7mr9686081e87.46.1795994281944; Sun, 29 Nov 2026
 15:18:01 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
In-Reply-To: <sashiko-outbox-219595@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:17:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
X-Gm-Features: Aa3M54qz1mngra0uNcc-mQYyYBW3kUOMJO6nQG3CwyflppUJI3j8eudRe7F7WDs
Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: sashiko-reviews@lists.linux.dev
Cc: Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, 
	dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

On Tue, Nov 17, 2026 at 9:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> This commit adds gpiochip support for the FT260 multifunctional pins,
> exposes pin function selection via sysfs, and tracks enabled GPIOs across
> UART modes.

And yet your LLM inference fails to see what kind of architectural
violation this is. And this should be [Severity: Critical]

> [Severity: Low]

Instead point out a nitpick!

I wonder if I can add something to review-prompts to make it
detect things like this better?

Yours,
Linus Walleij
