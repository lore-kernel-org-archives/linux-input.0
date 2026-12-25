Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167832;
	b=yTrf5kcbJOLTDpESDpSzQDyT61dk7dxHmG2lWmgFi7WgtqLHnXwUAO3tZ4Vzh/TXd8sy
	 uZ7GjdCCTQkyfsxN9PlIXaHfUPl7I9XwMNbFiNtake+1GzAjfVKud9FxaV8m2mJsZyJH9
	 YxcBOD241fRr85y6uMKZyYKOVY+wlFBZcPw8A1oQ5VxOrGIUMbuW6JU9STtKag4ZWFH3O
	 GV+t8bVPV2Zb9H0MFatJ/K0ZiIOApFWBZfbYF5jeuTzs1vERnsfP2lePU/qlWK2EIfBVu
	 5n9iSIDMJWjLqYRlwAkY3rOYIpbxUpsofqK/ZgdQMCYqBmlliaakisfUr/unwegOCDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
	b=hU5Rhj0WEJWc1zaWHNdXaCkgcrIwyjPj25LKXYLy1GSXcwMb5/JEojVl6vNBjH4ke0uw
	 FXI2LGGc4G5V7bhDNCIUWaCZkLyvBez9rJ1fX67/T4axJMmHke3TE+/sba5riNzpydTv+
	 3pBRwlISYlEs7CF3HjxGw9hYzZ68BadNsrSgVN6a2sHsf9UucRjhLxDpyaqdKGVR2VAYc
	 0/+pABfgYBmtvDR2TisyLVJpiEV2WnPDF+kxB5ScTl9qUHL81R2UpQzeArDllZoPxf7uP
	 JMLdjVvCN7lmR+qPtt1y+Hcq0Tfj8sT5PgTNaBnof0E6fOu5iSzHfhmjjmH6CQtKWug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6247A606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 03:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6247A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgALhuCs
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so7481186eec.0
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 19:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167831; x=1798772631; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=zgALhuCs/D887gf2vPSELvXMdjuAZ97LzRV3A8dxfCWn9BzrY0DHOVazY4vtG8260O
         EKYEwiao/mZNSImvv/Lh16UqSmcZbHD8A/YFYZ+g3Jf8L7XVC3AOPq/GuGMhN4LLRrJ0
         GLBsQY0r0kkIrWKCm1BIcG5KY2PwFk2CSScshz92pZR+cEsG4ch0wKb7Rxsh2uA/lbfZ
         oD12ge9PeV32a246X/tMrRqk6pNfqxb+TwyX+3QwcDEpmZQmu4/7D/o4KPMKNMP16o2N
         93ggMP+BMYvyHK0Mm4q4835yM/Y+zMIQTsr2FY/Ytzdp5hsOUiuglPQzdzlAMKDnAtGY
         VlsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167831; x=1798772631;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJUvjps3dgmhY1EP39y7P7slBs4jF788z2ZA2hufw5I=;
        b=kewALNKqQy6DdgWfTzzcKDXttjSxOym59/MJfgL4d5FaibGgS3cjhKxgPx9Ov+ALMm
         NvL8NXAPdTJd1LMLNUAu6E0n5llo0tfgcz+Hl/KtX/Ft7DuTIvxCjt1wF+kx0aB7tcuq
         iv7MV2BLxJoVBIRu9x9py5CM1DsjQvkb/6bZRIG8z/wWK/n8PKVnPhLkWNFHBXm9Rbqw
         fftTI0M3rSQ+c7o4ouu3aYfP37QlgPv0ILy7mUyD7+Ld4DGYBOXp4wBAFNze3Ec2hyM3
         UcLvkSZIxAA4HRa/NaCBPsjEGg9kWrNeyEgYwhS5DuPcyzGyuKPyFwIXqnQX3eAlzKMV
         T0mA==
X-Forwarded-Encrypted: i=1; AL+hErFPG2KKpLex8zwb5vz4GeHZms6L7an0n+rr7ax1x1/GWTLuWgiVkVX2FwRN9zDDyw9U/Nw0bwuSPQfKuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtw6sJom2C7PD6GxydM8vJIrxKK6HoHskqZNappwjKhrODcZLK
	0RsgGzCxiJoGxrMWHc6N6QtuDvimRx3qpoepRt89egReHVlg0HQKbkrY
X-Gm-Gg: AZFdTZdrB602gtKwfpBrxHEqeqEAapQD+TjQw63b9MaUAX27dLXJk+cKyNcTbb9V/a8
	koIKYGI6KFr5vFNKiJBta/Ly6KB9ih/W3h1kl3fM6clNolKRa5A8NVW1CfN5vm4VHUvNDx7Ixyt
	IxnCW5e43O8tIJv6bzVio2k1+iMKhjJN3Tcda21Xo7KrcxsVpEUEDTyfe77obr8fTzNUJyAa6Vz
	ZklFCJ/OaQkogasoGZhlqJmtKvb+2KJ0Nx3VO62CnlxzQX/mj9E3wgBsP6ZUHaPItwkXoUQXow4
	gSzxVuW3B9YJOy37uTfX9UPIhlOMfUVY74hA2F8UYwI4fZx5z9/FRBK08YDhc8Cj+8qN/OpwZmA
	oKUglmT40z7sRXUQG9PgfXnut7uS+CW3dS68UbJsPDZjkd2qZNrokAtkDRd/shIvnuQK9G6GWzA
	DWNa6Laio5U4sdJMfYRk3x01uhzXa23phyDE6ji0a9aWtMch/6Tudd9Sg8lCnmfENa47Sp5sWx1
	nTA4N7/E6VRv0b0yQ2f1GQmnop+p48BOc/I2Wn5GQD3J56k0KRGugltmxkeXcdfrberkStJ7DLV
	vhHUdtRvjCmUnIimXtRX6FsLQqAl4CDQQXJ6O8wm/46+nbqdk7NDQSu3EVRuE1l3S1nJ4MY9ypR
	hAQsOTbrl0rywieM=
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr13393801eec.6.1798167831497;
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm10085591eec.27.2026.12.24.19.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:51 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4 - keep supplies on in
 suspend if wakeup is enabled
Message-ID: <ay3dDc5u_gYPtwvZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>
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
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-2-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:24AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> rmi_i2c_suspend() arms the attention interrupt for wakeup through
> rmi_driver_suspend(..., true), and F01 selects its wakeup sleep mode,
> but the function then disables the vdd and vio supplies. An unpowered
> controller cannot report a touch, so the wakeup it has just armed can
> never come from the user.
> 
> On a OnePlus 6T (S3706B, falling-edge attention GPIO, vio from a
> GPIO-controlled fixed regulator) with the touchscreen marked as a
> wakeup source, cutting the supplies also raised one attention
> interrupt, and every s2idle ended after 3 to 4 seconds with nobody
> touching the phone.
> 
> Keep the supplies on in system suspend when the device may wake the
> system, as edt-ft5x06 does, and skip the matching re-enable and startup
> delay on resume. A device that may not wake is powered down as before.
> The cost is the controller's sleep current while suspended, which was
> not measured.
> 
> Loic Poulain posted the same suspend and resume change in 2021 [1],
> together with an unconditional device_init_wakeup(); it was not
> applied. Here wakeup capability still comes from the "wakeup-source"
> property.
> 
> [1] https://lore.kernel.org/all/1637085699-1914-1-git-send-email-loic.poulain@linaro.org/
> 
> Fixes: 946c8432aab0 ("Input: synaptics-rmi4 - support regulator supplies")
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
