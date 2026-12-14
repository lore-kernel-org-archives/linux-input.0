Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284082;
	b=SfH8r5BR/md1M4+vR0TtwKA4h3gaYvy3yaRsYwxHRClpYywQRZIovLiL6TbWc2ot17fb
	 sXbqeORVgTcs4TaFIDC8L/qrecwrr5Bl30pDTs+DknG6Bu7vcwaH86roEMO2vE1h4W3Np
	 FQ2Tr6RTm5bVfRQlvFEFrrersB6NCpbvjTNMK9ioJLwgqA0jro590UNNAGlTK0eubRW2X
	 aS47Qv7VRmXEjzjhdc8mtP7GkH0vV2MamIfq06bTw9wIVTKWaIQ9ksHdd7cYoB3VMtmU3
	 XU8fn5SLE4I9+K+bDZtXuYOwFi4RK+qBCKFzI4wm6hK2yj4F60yQ54onDyfHnPoWgpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284082;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=8cms0nOy+jksuIPJCiqH6EWcC20r0Ib5uXTG31QZrE4=;
	b=ZHGe4/pKOIlBKzsOw3ql6BkX/rzBq3yS/8bmxbu5HbqSIJNhdzkItxIzSrXPWKJuZ3vD
	 mTUw6dsQYBagygX3y9MoX9geX38x3QoOiHHCZ6l6Up+8/CJ2uriLEMkT/W00WcGHggeDy
	 zqCwYlHiFSCGqKGthvbc6KIlZCL7Sh+/PnVz0JpO5/zmCpCFzAPfOzqhx/Z/OGslyYl0S
	 agP2XOov07pzl8OB1eFPRgKruNzeHG9prfHS/g0Wj5JMlKZiBPsIoUhGlvo/NVKr4bQnD
	 DikTuJiwdvhT6zQEw+Kdji9UP0CCduEjeDE6QC1ClIK9B0NShhfA5Xs4eqHZcxmHXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsAsYUNP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD4E606A696;
	Mon, 14 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsAsYUNP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99F61F00936;
	Mon, 14 Dec 2026 21:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284082;
	bh=8cms0nOy+jksuIPJCiqH6EWcC20r0Ib5uXTG31QZrE4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=RsAsYUNPSPjVh1r98oEbUUamT7lyDIv/WlsHpLmq68Kg21LDl/wxdOD+4EEOWNvK1
	 owaUBHMqqz4ErXu2MjqB1NNRuLajRnmyHOf2+ZEmx1WUlXiETktGr5TCeIahhtALNm
	 r7eF5rAaV2wEVMm+MLjFXTNlJSYstWLeW4NEKzEryff+zmJ7cNgM7ReXk1nQ6rIpfM
	 BqA3AacZYAUO1dNLg5bM0vmsiWISdqbZReSPspatZp89I2cAog7Uie2OyfbUEDEjdL
	 90w5ZbDqHqSnP6SjXO5Te1uYTVe7cae29P2/9FzVzCA5+90j+lLQWcXQjV4xLKkEB8
	 K3AyG04negsMQ==
Date: Mon, 14 Dec 2026 22:34:39 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Siarhei Vishniakou <svv@google.com>
cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
    Jason Gerecke <jason.gerecke@wacom.com>, 
    Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
    Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, Henrik Rydberg <rydberg@bitmath.org>, 
    linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Input: add ABS_TWIST and support it in HID and
 Wacom
In-Reply-To: <20261126024337.4168845-1-svv@google.com>
Message-ID: <6op990o6-12p8-p400-1o0r-94q748r5r01s@xreary.bet>
References: <20261126024337.4168845-1-svv@google.com>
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

On Wed, 25 Nov 2026, Siarhei Vishniakou wrote:

> Some styli can report rotation along their long ("barrel") axis,
> commonly referred to as "twist". While the HID specification defines
> this usage as HID_DG_TWIST (0x000d0041) in the Digitizers page, there is
> currently no corresponding evdev axis code to expose it to userspace.
> 
> Because evdev has no MSC_SCAN equivalent for axes, drivers and OEMs
> currently work around this by mapping stylus twist onto unrelated axes
> such as ABS_Z or ABS_RZ. As a result, userspace input stacks must
> maintain device-specific workarounds to know which axis carries twist.
> 
> This series introduces a dedicated ABS_TWIST (0x1d) axis for single-tool
> devices such as styli and wires it up in the HID subsystem:
> 
> 1. Input: Define ABS_TWIST (0x1d) in input-event-codes.h, add its name
>    to hid-debug.c, and document its semantics in event-codes.rst.
> 2. HID: Map HID_DG_TWIST (0x000d0041) to ABS_TWIST in hid-input, compute
>    its resolution in units/radian, and add KUnit test coverage.
> 3. HID: wacom: Report un-offset pen twist on ABS_TWIST (zero at top/-Y)
>    while keeping the shifted ABS_Z axis (zero at left/-X) for backwards
>    compatibility with existing applications.
> 
> v1: https://lore.kernel.org/linux-input/20261110020632.4003499-1-svv@google.com/
> 
> Changes in v2:
> - Rebased onto v7.4-rc4 (8d7fe9885c62, including hid-for-linus-2026112301).
> - Patch 1 (Dmitry):
>   - Moved ABS_TWIST directly below ABS_SND_PROFILE in event-codes.rst.
>   - Expanded event-codes.rst with precise value semantics: clockwise
>     rotation when viewed down the barrel toward the surface, zero when
>     the neutral reference faces the top (-Y, north) of the surface,
>     support for both non-negative [0, 360) and signed [-180, 180)
>     full-revolution ranges with wraparound, units/radian resolution,
>     and the distinction from ABS_MT_ORIENTATION.
> - Patch 2:
>   - No changes.
> - Patch 3 (Jason):
>   - Added comments explaining the forced angular resolution_code in
>     wacom_map_usage(), the order-dependent double-mapping in
>     wacom_wac_pen_usage_mapping(), and explicit ABS_Z emission in
>     wacom_wac_pen_event().
>   - Emit un-offset twist (zero at top/-Y, matching ABS_TWIST
>     documentation and HID_DG_TWIST) on ABS_TWIST across all three pen
>     rotation paths, while preserving the +1/4 revolution offset (zero at
>     left/-X) on legacy ABS_Z.
> 
> Testing:
> Hardware-tested with a Wacom Intuos Pro and Art Pen 2 (HID_GENERIC
> path): verified ABS_TWIST reports 0 when the barrel button points to the
> top (-Y) edge, increases clockwise when viewed from eraser toward tip,
> tracks ABS_Z with a constant +450 (+90 deg) offset, resets cleanly to 0
> on proximity exit, and exposes min -900, max 899, resolution 287.
> 
> Siarhei Vishniakou (3):
>   Input: add ABS_TWIST event code
>   HID: input: map Digitizers Twist usage to ABS_TWIST
>   HID: wacom: report ABS_TWIST alongside ABS_Z for pen twist

Now in hid.git#for-7.5/abs-twist, thanks.

-- 
Jiri Kosina
SUSE Labs

