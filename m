Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129095;
	b=mr/ECF+5wzIzjZZNqVdF4VN+tiv9dy+7Fqs22CfOcSAi/+xjKSL+c5yW8LMWaPOtBNRc
	 9t2IBGqlGekDHTekS3ogIK0BmXF5gcMwoi+4e9ISb0siWTQtP1R70gMmDakoJyrGjiZZu
	 OGPqLEYzGvdKsTGvzxE00jEtXMwgwpaB30wDEBgaoyJQidUTfytZP1P1p3Pmoivp60M2S
	 gLH7gz04CEUjHgsHPM3XgOc6Zbmd1czadE8qh1CEJQrdZ3EZpgDZbYAwojW21mfviIe8F
	 X6EaK5hzbqhUnCX/xP6Vc/WLAdM+xBfKz6n0BfIjTV2aIZRWSseTtOnBPxwsrjROaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129095;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=EFl0hkEoXp+x/2YQyilE0eVimVWH/4p7eY/bjfv69Mk=;
	b=UqJ5cxcJNXG0GgPjvL7JzZqcAQQT1pxa3NdYkvq2r7cH14SdMY8tYW7/lSqD8axg8m2K
	 pLbD9110tmxfdkAFLC/dA6B5/2+BEz87zpJz2nqVwBKU7jR3iHFc8UTtfY3TFOjBlfjej
	 MiaWzKw7Nw86voMlFOFJhbznBhk8WYupIsQ8B/7scHqw5v1lRdtR+cFf1m7zfoAN5ofmU
	 TwLdm/sag2HKLnG1ITtmrovMXY1SGPSBHmELQZIYHpb6z3P7k2k2LjvLO4ms0UXZw8NIf
	 Ke7u25Lo5C9RLwCv+cqE+/f2xYk8icd0UpO5FqAsZ3fhdYGmJ3sZcWiUzJ9U6Y1OQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PO4UmHqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94B4606A31A;
	Tue,  1 Dec 2026 12:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PO4UmHqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A1A1F00924;
	Tue,  1 Dec 2026 12:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129094;
	bh=EFl0hkEoXp+x/2YQyilE0eVimVWH/4p7eY/bjfv69Mk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=PO4UmHqx0B/5Y3eivHTUmesN8HJEtMkCGzczBszrOqbbb1mdbKR9kT4PTuBbMOo/H
	 ryb6tTuZ3qIwZFvdcGoy8lvco5zS42F6RwE3GhGjhhPamlqYfo6Fbp009p/ilsPxXh
	 iYP06rXMwAM2T+UcRQ2wpAdEOaHTOBfj+Qkx2HBASApUHjlwny48XhI+h1QN6CXe0V
	 0iKL4Gezx20wQNj1qD4ekLsWVooDqe9xB7bhRayFJY1n//1mPm1p5/A8DSjcQ8AuJX
	 HvA61OG842TnzKhRPLmLYHJHReFVtG0oHxzzI5fL5NgCfZw3E3fJLYV2HtfrAiOPla
	 F1CHD4F8ApUEg==
Date: Tue, 1 Dec 2026 13:44:51 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Stijn Cleynhens <stijncleynhens@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: quirks: add ALWAYS_POLL quirk for Ajazz AK820 Pro
 2.4G dongle
In-Reply-To: <20261126200802.3717356-1-stijncleynhens@gmail.com>
Message-ID: <72q929n9-qo8r-s3q9-9ns1-36q7r3q601qq@xreary.bet>
References: <20261126200802.3717356-1-stijncleynhens@gmail.com>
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

On Thu, 26 Nov 2026, Stijn Cleynhens wrote:

> The 2.4 GHz dongle of the Ajazz AK820 Pro keyboard (0c45:fdfd) exposes
> five HID interfaces: keyboard, mouse, a consumer/system control
> collection, and two vendor-defined interfaces (usage pages 0xff60 and
> 0xff59) used by the vendor's configuration software.
> 
> Nothing opens the vendor interfaces during normal use, so usbhid does
> not poll them. After a while of use the dongle stops delivering any
> keyboard input, while it stays enumerated, until it is unplugged and
> plugged in again. This happens behind several different USB hubs and
> docks, and not on Windows, which polls every HID interface.
> 
> The AULA F75 Max ships the same dongle hardware and firmware (bcdDevice
> 1.38, byte-identical report descriptors) but enumerates as 05ac:024f.
> That ID already has HID_QUIRK_ALWAYS_POLL, and that dongle never stops
> working on the same machine.
> 
> Booting with usbhid.quirks=0x0c45:0xfdfd:0x00000400 avoids the problem:
> the dongle has kept working for several days, where it used to stop
> after about an hour and a half.
> 
> Signed-off-by: Stijn Cleynhens <stijncleynhens@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

