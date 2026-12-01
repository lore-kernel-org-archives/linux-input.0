Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127564;
	b=N9QxVlKDL1HAcg68Rf5bjv5fJu/HEZwVYinSyUdyUorNi15RGzsWOWfn2XbCW493PFQ4
	 SvqAULmGskPQC4aVtZb5iI21hkD98TjzK4RITsjiByDW24iPhvo8/Dd1L58ihIP7EIXW2
	 iNZu7hpc208QJdmcQnSbu8EM43S5o4Q+cj4AT4xoXrSfSucLQrhzKFucEQSf5m5lZchOq
	 tk/l5wk+/8rAYZ4Ccnn/gdaox11Mix9V/HKl0bUhi+jDd+mYmE9AscYIDieHpVIFyHWkE
	 HFz7Peyb7EB3PcLZWzkuxtRuquzyl4xwGm3IOSn9Ah7hP5O9Vumwr8y1gMJzy1FEcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127564;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=WA9w4gR3rN6/AdNHekQwP5QuJwepcwADbQ5eSHXKflQ=;
	b=cplh7JrFySk403PIX4vR7PO7IWWnlZ71FDvt3g3mPkRVO85r5l7rnqyChtjs5ap9GGP5
	 7lrebnwBkQHKulMuCtmXo0yVdelxxyVQq1Y5Zq5e6XKC32QZUNiSbd2XotKDTc8RiL32R
	 qbuuuDiWXIClpaqjayrrxO4hk2s1pDwIlrXIjzgAaKptPmxFADPlxmxQiOyocmi0d71yn
	 UxI6g+VSBKgo2CZfyhFlp/JquS0vaQvha4BEwGWfTKnosYyZnQV4KB5hjFa72tO7nYHwa
	 GT/5wOS3TnNTcLWOd4fDXOtAvroCeXRDcsm4ydEPFISVIY6K98zD6iHXdvByTrxA6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzPDPtmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE28C606A31A;
	Tue,  1 Dec 2026 12:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzPDPtmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB3DD1F00893;
	Tue,  1 Dec 2026 12:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127564;
	bh=WA9w4gR3rN6/AdNHekQwP5QuJwepcwADbQ5eSHXKflQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=FzPDPtmAAQswgmcWwOVcS82WM+OBMVVhRcs0rSws2LK1HO4KF3OQSkQw5ug467sJJ
	 U3/dSOJaB/x8KZuNWyQJilBhyDw1AZ5LUSXrK3mt4wqVpyATXuf9rfWalm/Ifz1KKp
	 LzPPXKRxyYkK8yTKk5MOGg0pAFHfW4LcxnB9neKPWro2/W7QMfVL1uuHegm3gQ+6eJ
	 oBj8TklMl2mirW8jCxUKQob0pQoFMGrfSmGbkqaipKwigVRtcCX5/BILtF7PMmyQBm
	 9OJlWGTNEaHmV9WlCQptyIfY/Zq9sGEstsepMV2OaC77fcuV4hsX1rGBO3YLA2JMnp
	 +00aRHo6aRnLg==
Date: Tue, 1 Dec 2026 13:19:21 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Torstein Eide <torsteine+linux@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, Hans de Goede <hansg@kernel.org>, 
    Maoyi Xie <maoyixie.tju@gmail.com>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] HID: lg-g15: G15 v2 contrast and game-mode LEDs
In-Reply-To: <20261109171727.2812614-1-torsteine+linux@gmail.com>
Message-ID: <9sn3pr5p-8pq8-08n0-3o05-2s6n912sqn05@xreary.bet>
References: <20261109171727.2812614-1-torsteine+linux@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 9 Nov 2026, Torstein Eide wrote:

> This series adds two LEDs for the Logitech G15 v2 to hid-lg-g15.
> 
> Patch 1 exposes the GamePanel LCD contrast as a g15::lcd_contrast LED.
> 
> Patch 2 binds the G15 v2's keyboard device (046D:C226), which is
> currently handled by hid-generic, and exposes the Super-key-lock
> ("Game Mode") state as a read-only g15::game_mode LED. Normal key input
> on that device is left to hid-input, with the same
> HID_QUIRK_INPUT_PER_APP setup hid-generic uses.
> 
> Tested on a Logitech G15 v2, together with lcdproc (g15 driver, hidraw
> mode) driving the LCD: the LCD output, the contrast LED and the L1-L5
> keys all keep working, and the c226 input devices have the same names
> as under hid-generic. Also tested across a suspend/resume cycle.
> 
> Changes in v2:
> - Drop the framebuffer patch; userspace (lcdproc, libg15) drives the
>   LCD through hidraw instead.
> - Drop the remove-path patch: hid-core holds driver_input_lock during
>   remove(), so raw_event cannot reschedule the work.
> - Contrast LED: clamp the brightness before indexing contrast_values[],
>   and restore the contrast on resume under g15->mutex.
> - Game-mode LED: set HID_QUIRK_INPUT_PER_APP like hid-generic, read the
>   initial lock state before registering the LED, and guard the cached
>   state with a spinlock so a resume-time GET_REPORT cannot overwrite a
>   newer input report.
> 
> Torstein Eide (2):
>   HID: lg-g15: add LCD contrast LED
>   HID: lg-g15: report Super-key-lock state on G15 v2's keyboard
>     interface

Applied to hid.git#for-7.5/logitech, thanks.

-- 
Jiri Kosina
SUSE Labs

