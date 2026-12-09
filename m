Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841263;
	b=wODUaN9BNYCKQlzAYqrjcbyqK8flhl0yGMzyEbYrwuQRSedCGYBtTh01jBwwFgC60BiO
	 um5tVWB2Fea3y40St2OnYXEy/syKK0ZwT9AEpjKcd2+Vf86+CVQ8QsQIQ+cU5wOO2qARn
	 UWp0GLMPzHTUTgiPR7djqqorOzf2n0U5I6O8Vq3vSEyc5SiTBj0eSwcxXjqIfV9M0xflp
	 4WciVp2oRTNm4GtDnjBQm16RXn1tmhPC/oNp5hBOQBr0UNYxhjEaGdhbjsDpKt1Nyd2gh
	 Cf8jg2mV6cwL96eInqCX4BRZpMhH5gOtWNuiAQ2fFsR9laJNuTyG5rpIjRqWp89X3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
	b=WFEaW+rRWaIUR8xtjarxQwVqvcE/EI5JD3s38Tdf+rBT03tTcTBnas24lSROnbzXQkhH
	 wgklqo3/fJTfkHNFfbAf/rEggNX6DMMf6YoIQGmpfndY4zPu4kqFrFOFsZVTV+9mT1Gcd
	 H4uxLK6mYk6K/3Zxd+dry+gpXDDshcbNkQrvTGBO+rtSIxS2S7WjJIsJjkIOMWgNWj28K
	 Bz93bdiUmSMbSGHB7N1Bs2gzqX6Xm5n/+WPSUH1gm+Dyuym/7JSUZb0oYApCfLpatd+uo
	 qn8W4ktx/SOqiOv+oybYM0Ru0DGy5U6zKvtUFib6XI5iS2nsfW0EQ7c1fo5ciKjowlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i8yh/lIX";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1301606A323
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1301606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8yh/lIX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so6251935e9.3
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841261; x=1797446061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=i8yh/lIXQTfQg42R8SvGS+K/X5EjbuO+4d7syoOzXFzSm3RSaCmp9iTC2hCUf89PHt
         XsMrG7jIwAOLna35Jv5o1GSEWnqqn8+U916oxh6nbs8wqgpxZ70yMKmV8Iw5aGcN3BcI
         V17gJtjx6GwPj+G0RBBQOWvkNUDQ9rbq8UwupMp/IgKapz60301Ky7IixtjJtsPdnoZd
         doCgXqVApJNYHZZVZoSkltS5zxY1Lr2NkCvXBnf5j34bXiu0NAhWoocx5rnTPt/uN5zV
         JFZvEWgRG2iB87vBSg7RKzV5Snn5EW+bo/xFYafinNshCI880dyFVgK551i2Uen8plN4
         2Krw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841261; x=1797446061;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPM6Su4DcBW/z654Np0ZGRLvRMXZQRFyydqgAwYA4js=;
        b=tHYjIydIOo8v6j8Ey2fGmIcuzePBvugXNLCFMGfod95Utp/FDq2lL2TajL10DThX2U
         ocWzPVeXht9TP1MLq+sHuuZiASl+itmjikdsaztqqo0ireExBBNrhGaN0u2hmkP4snBU
         3qgu8dedUX6nzA3e7NLLuXQJzQtj1uRYLi4T77haxcNU2oOlqoV5A39hrANG6AVoePXx
         eucl6X2UGJ0t8Hq/wtGavdAcGhS3FABvdOmXN4yn76E+hxd4y3HfVd2ZCWnf5AEZC8U3
         tiPtF01/+Cqt8JRWu4NZpCd4L9+egSNmyeydrpkr5tBXqpdii28pNA7+ps+h5d6AE2iE
         3paA==
X-Gm-Message-State: APuU4Z9WMkcmLmmzuM3uvBAQNftNON11zwG3qZ5iEI8Ap7DXX6zEl82x
	MSkqs3FovOSYhQQAQXsIrfZwCXvZ3M37lYcDZaIqGlqUiUvOtMpxyELt
X-Gm-Gg: AZFdTZdbhJeYZiXa2T8VAr97xwXKIsQc2ljnhk7V256k9/6jrbHf1yfE2VLWDRM/UD0
	inqVBrx82Y460G3D+Jta8RBF8djGUru4f94z45Rn8vwhul+w8Ak8euGGK5BlFfDEme4MBy/s/b9
	3khtpWLimZecv0IapY3O2AjKhdHd2Y7qn0SS674DWN9itR1WLY+l+ytzoUQVnV1QflKDA/jVSuA
	qPj5ADkUkASwzgIyVR4PJ0edQN7gtI8NMHqirFs+MHFLhnok+U+74BFwxfX5p8UXX9qUh8R7ypT
	Fhd/NtRjvykkvC69I8mB6X4jQdNqiXZj5NcypX6exsApYonKwSU+xcvYaVGWZRo0Y30W/OJXOdr
	EZPm1nrDhijQGOND38YPnC/tuCfQWp5dN3ugm0DzvQnk/EuW1+Mase8XVkxZ+U0ExJ2ZNJHH6tZ
	gKA6T/rw33vO5RzBZwaluzYVLNOOjYdwt2fuokffyiAq9LQqBEKJD588/16OfN7iZwrRceN+GWD
	3buxRKPTlv7H7ZP5Y0gOMLMpTVkzvbbDuM0ftHbE5A8ZO5wv5qTGmpuWKaFdsQJ0lNmkFex/9U5
	yghIpmjUob71nzqVa2RNqxwxmZTOJepnd+P0HKu6oxVn2R1x8Y1LTh5vDH6mqlr4uUlgnN6uUe2
	OlB3I66PdHL7Rc0B6tng0m09i5h5KoHKK6k4lBKrXA0xlyFx4peTrRvez1NknHr1GWw==
X-Received: by 2002:a05:600c:8b70:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bc0ecd648dmr70415745e9.2.1796841260786;
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm7979981f8f.44.2026.12.09.10.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:34:20 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: surface-hid: support keyboard backlight on Surface Pro Keyboard (045E:09AE)
Date: Wed,  9 Dec 2026 19:32:44 +0100
Message-ID: <20261209183246.316058-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
References: <06ca6c0e-ba61-4ac7-900d-8f4d588ab4d6@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Max,

Sorry for the slow reply.

On 03/11/2026, Maximilian Luz wrote:
> Should this whole thing not be an HID driver? I don't like the idea of
> hard-coding report parsing here.

Yes, agreed. The keyboard's report descriptor already describes the
backlight: feature report 0xd5 lists the levels, feature report 0xd6
holds the current one, output report 0xd5 sets it, and input report 0xd5
is the brightness key. A small HID driver bound to 045E:09AE can work
with those reports through the HID core, so surface-hid stays a plain
transport. I'll respin it that way as v2 and drop the changes to
surface_hid_core.

v2 will also address what the Sashiko review raised on this version:
locking around the cached level, not stepping the level when reading it
back fails, restoring it on resume, the LEDS_CLASS dependency, and the
teardown race.

Thanks,
Ramón
