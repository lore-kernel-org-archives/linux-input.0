Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129033;
	b=R9+I42v6j37kwP+AGkn4lnAZKVVhN0tYQ0JIBE/dh0n5kJdoLpCgX6dv5T+Ni/eT4Rd1
	 UgWpHi5WYUKZwGlgnARYXn1qoC89GSj2cqgfWJ/FUhyKKAj2qA90WQrz8KFNL0QbKWMYF
	 6VBfOjH2z5mbMMy1zOrBr965a0JmJ2LZ9ObDY/yxO8pGO2ZQuLNScy0ba8ctWC/pXRQaN
	 nNVrCHvw3E/I3DX3S8qLURU1WipezskZfs5vzPNj8YNzR9bPeePLbweDpPcDJKFcW5AF4
	 AHwPag/M7JjOuJGlaYLwjHf7lK4kZx+rcDczPmohFjgUQmS3RVszrur+Utcu0oiyzQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129033;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=wFSg5UgjM78//8w7Bz1UtjtAYSrqmX/Q0cXxpxH/BEE=;
	b=qZSegAgBpy8nyvUhrAcg4L+S+MXrVBcu1Ke8YefhrkCCYIpyy+ibWWECpEVlaM5yjZiy
	 wKY425jKOh0ft7LvUwrxOXD+dVhdS2MB3Iwyxa7sI/1PZ/OAK0kanxUjpNiXs9m/gwlu1
	 F+kw4EXuHy+kr/XgF8BpkIzj8orV1r7FalQlId5g0C/ExslyRIhv5lVcHzsvJNEdwqjdM
	 UpwzgxhHaOEgyiOc7oUpNDhe5XUbCOK/mhUfpaGf5/tO7q2DciEdhnegv86MSk4NqOzch
	 t8B71kF8E0p4fFBmNT8zUyXZw/3fntdjno1nt5mx8XFhr+iSp3+umE9ritY8NAtdolA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLpV6H6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3322606A31A;
	Tue,  1 Dec 2026 12:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLpV6H6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF3BA1F00893;
	Tue,  1 Dec 2026 12:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129033;
	bh=wFSg5UgjM78//8w7Bz1UtjtAYSrqmX/Q0cXxpxH/BEE=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cLpV6H6GxXiMJMil0GqS/+OCCcOkDff9DQ835UlzhO6mBA03BNzMFhhiLncj+Ateu
	 THrbC4z6NqqhFXyQW/lOQgncshYSbGkAxX4TVQ2NJv+G2FiCqnGQplEmHdVe3EFQ7o
	 9mdkLwo1TrOnXOQMC8CnIkxFxc9MMlgx9mb+abxpBPwsKzLCcrLd4opqc+Xcbfa9Au
	 1eOXUzTJh+N1TucS9J0OrcKksaq7hKplkQutDho+fsQYYeJ1pGIjQ+QltBBw3GVMV8
	 3TYfP1m4ruro7tb0vGChIT9eGTkoPrnBFUIFrBBVfejCSVqm6tCOCqMwgl5K9C5jft
	 q6VDn63i+kc5Q==
Date: Tue, 1 Dec 2026 13:43:50 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: John Vrachnis <john.al.vra@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: quirks: ignore Sony cameras in USB charging mode
In-Reply-To: <20261124-sony-camera-charger-ignore-v1-1-65e457b43241@gmail.com>
Message-ID: <136p95p7-o926-87n4-rr34-723701654nsr@xreary.bet>
References: <20261124-sony-camera-charger-ignore-v1-1-65e457b43241@gmail.com>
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

On Tue, 24 Nov 2026, John Vrachnis via B4 Relay wrote:

> From: John Vrachnis <john.al.vra@gmail.com>
> 
> When a Sony camera such as the ILCE-7M3 (A7 III) is switched off and
> connected over USB, it enumerates as 054c:0994 "Sony USB Charger" with a
> single HID interface. The same ID is used by other models in charging
> mode: usb.ids lists it for the ILCE-6000, while each model has its own
> IDs for its mass-storage and MTP modes.
> 
> Its 19-byte report descriptor declares one 8-bit input with Generic
> Desktop usage 0x00 (undefined); the interface does nothing beyond letting
> the camera draw charging current.
> 
> Sometimes the interface does not answer during probe. usbhid then gives
> up after 25 seconds, and the device disconnects:
> 
>   usb 1-1: Product: USB Charger
>   usb 1-1: Manufacturer: Sony
>   usbhid 1-1:1.0: can't add hid device: -110
>   usbhid 1-1:1.0: probe with driver usbhid failed with error -110
>   usb 1-1: USB disconnect, device number 25
> 
> This happened in 2 of 6 connections on an AMD 600-series xHCI
> controller. When probing does succeed, a useless "Sony USB Charger"
> input device with a single ABS_MISC axis is created instead.
> 
> Add the device to hid_ignore_list so usbhid does not bind to it.
> 
> Tested on 7.3.4 (Fedora 45) with the equivalent boot parameter
> usbhid.quirks=0x054c:0x0994:0x4: 13 connections in charging mode, with
> no probe timeout and no input device, and the camera charged its
> battery to full.
> 
> The problem was found, and this patch and its changelog were drafted,
> with the help of an AI assistant (Claude) that analysed the kernel log
> and the device's USB and HID descriptors; I reviewed and tested the
> change.
> 
> Signed-off-by: John Vrachnis <john.al.vra@gmail.com>
> ---
> Side note: the older Sony NEX-5R exposes a similar "USB Charger" HID
> interface (054c:05b2, a consumer-control descriptor) in charging mode.
> It did not show the probe timeout in 6 connections on the same
> controller, so it is not included.

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

