Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798609866;
	b=mnOYpnCJjM5wjysjUbGZ83SxuBCu0JNSpd/tbvLtxHFzj0Db9BCDebiYu+OyKBMuDGEk
	 dsfBiUP7GezVfFhKDuE5xRb8nwqNQLFyCE5dHIqRWucGjIpGXMKTqwXy6fhqJdaJjxe0K
	 n11wAn/b7VniT7jzRrffg1A2Cpl8G4RhZRDkrjmlXYs1hD4F5/n0irX5/gqC13N3t+dlC
	 Zgus2br3ajv/EAu9AraSImMv9tHHGVpZTG9ZvU0lNGOvb65Tn0CX4bwWQ7aycnq6ruukg
	 CPfAiWszRn1km+f3bAZdHqzxL0/kcAUOxtnhpDki3ZXl9AKqdr5RxLxm6cbDygfiLkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
	b=nrciZZ74xw/CaHyv5IrOaDsZBx3KpnNsfnAgYJfM5eAq5LRv60jB1CvtKW8KidDC1tqY
	 baJ+8LoOfvMruB0rAqTQJO+7S+sAtktD2k2VxHq2DTCuX7T3Ejvmp/MrvcGAMxwiRDCrp
	 Tc7HkbxX9gY8U2E+KbPbQjE4nuypO2WnuJoadBpi06yUhpR7TOmKhi7I5/cP9k5CMm8ZX
	 +1muUeV4R/5x3Fz4QRGEBYqabjJQqH9h0KbwBEQHEICbfHbcM2HgoUDx9YYfyahYmb2wO
	 9K2IqGpvZk8cNWFlhSMrJjWQAS1Iz7QJ3qD/ve15p/a67iBiW2/AvhtyAq0hkKSncoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67774606A335
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 05:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67774606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59fa9b695aso968269666b.0
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 21:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798609865; cv=none;
        d=google.com; s=arc-20260327;
        b=Irq35LnTw2tAEbEk/ODyYvm7GjAaLB6q6IHK6/IVSV1TfoiffnatSWm4mBP4kLc4LR
         K34pKaBv/ohN7cLmA7Yrk9iNjAdNsU4NLmX2zIH/wdJffeZoHnZuS0oYbZ7HH0AKxfBL
         wGYNZa03YpEceb60S+qwgX3leU5SM2l6wwQwPQXHRG9RcteaRKJzJ4IONbO/2oVo12pA
         jf31f6Ak6EhI+6bpgaILarN7X0XHtDYIEzNo+afIDcd3fFfddp7hx3aS2tuDyzXfelxs
         QJgNpMerqVYz564RP+6pjhSXjP9rCzIk5NouxJRVRrcg+R2flsPEE/N6GYbwILgMagoe
         GIrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        fh=VEbD2IpHVQTPuPW1vevtPzjqgJ4bFC/84/2RSMXGiwk=;
        b=njEoDP3upuT+6g9XR2IQUvdHqcBCi6JijVipIxZUAw5kKYKYAQz9T09OXwU1puxgOp
         AX3IqnBVfZQKZE642f5K4LBbDuIA8Y1ID5kEFBuz0FG4LCAg5H42zYVTK3LHz2dQrMNr
         9aVsRwIecWgWycMWb6E8yZ48C29G2nz2RF657/3owZq9riaTX3aG89jaY9aOtGHUKgrI
         JHheqa3V5BDQsdUKUwYCQHWqD7GeJZvQ5cUZ/dfvfzF95Spk/nguAiO+qMsJ9Tif2/gW
         GalO+FpPTg+LPttgG+n0dtL6r1rkJQzqOJI6jtO8U+g6oeAYc4mk3nL8jVcroUmDj8Oz
         WxAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609865; x=1799214665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=pStWK4zqbQo0B0OLAgaZ9eFWZZkiP3fXFKq2j03S2HUEdcI9Z9gDp6awrQO/VPLNxO
         kLudJjlqxhJu7jpjdkuUYyTxM7ZYm/XxH4RyZb1zg9xgS59K7Tynrtk/QQApUIUG8yb3
         qXyAC58vGElja3hWg18AyGz7i7fYvdP0tiWFdqJkkUBlY5H51VDsVXJhKlAtpTqezLZn
         y4cvBS+vgb2mYHVV88LrVWaH1seHw4ktPwVEdxivPvbMzrgW/OMEOfivKnXg0prHR26l
         xo/aTaBAuZ/2yeUEaCtDZNqoZ7YRbT/rc+I5NGrYGX6bige8hlkVkBKvk70eZikpe4au
         904w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609865; x=1799214665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=OrH8DcfQsE/ouaZjlzbFxu1NDb4iId19b+OMgD7/VRro37hc1i+rDZsaL5HXYivdlw
         UiK7bqAfI6hPcFLLxmKkSam8FHxMXEm8xZvCGAx41dZrT73mPahoepDHS8KpITTfDUzd
         SU614wHprwLkIgxRq0IDd4OEtDLNmZ+gE3a6ng5VdD8WDPYLbUsySh/WiKPiSazXnfJA
         2xdcuvE537kY/I0lOPgiqFkEk++aJ8rnaLm0NLmWSdF3oXYLV0K477voZDJuKRx9tElH
         LeM10O/CzM8Qn4OhN9mnrtXtt/VbSoyhHPnjZhcF7oAMmLhYrCW7lgevcbtaK0d7iIEK
         BEcw==
X-Forwarded-Encrypted: i=1; AL+hErEFxN/xJL0dzQpoI7fW6ydycfNfcp0USbGpZAGXj60bVMtkE6f1776J8fd3A5SlMYXAVjqMf+FKAxm3og==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRYtScaW/IwYqG2v6GK6HrmHe74E4/DyRVKf8QHOQVkaMcXUDq
	bxo/dQa68pJKaat3/NHEs3RYeA/dt3XHzEl6KCxGq+xwn5Y3BIxCcVhRFU196TNH2VX3Zasx8iN
	fuOsaVrecFoicAlREN0BR1Wfllq3nbp4=
X-Gm-Gg: AZFdTZcxcH2NUxdkoAOZltO9msQMvcUXqY0Nt7nFoRweSo0UUnj3gWsVHUiLwzPQ+Tq
	W3akbzdiQMwWX2jcBvImSFvGnMjOFwWlDfTo4mAZJCjzCZiPXRgJkeT0IVgjs5kBUSUxRHnsxd1
	hzR42m4w9IOHI3+O5/tF9P4K8C7WSQZUA31fe3pLHQIhAL/vujfJLFCRa6kVG4YsXs1vG4O6ihS
	j1QVl/R5+Q9Rk+CgbedOk3bEBMLWOlEdX7yFrNy1vSK6kzCZgBpA1fGDFTYnzF+jwZFd1L6yncQ
	lRQgrSDxtr023rf/JvlwHgBXJQ10woz9K3nTIQ9rpir0QVb4pNk83fw7jkWHPcccBQ9Z4BrPvL1
	kYYlPFpJIORxC1XQq/l2L60A/hZLr8E/iyEuZH9PpggJW/c3IEgRPvMzF3896QFboMzcdgmL4Kv
	O0eUfoFhbvQaD5wPloDJTioAVk48XmZ1POYyTWgYmZ3atDp4AGUe6f+LS0P6sYsEG+dwECNTlWI
	gPJt8XU3k6cDE/0eog1UXbVZy5gBfxrcSDwFX5bohDoSpYKRbZQTq4AZtQrtbcIPrZ4ArhpT8Jq
	UDwPncuD6JDK1mIhG/78lPEYqChmnvfj1LjX4282Apc=
X-Received: by 2002:a17:907:940f:b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c59ea80ccd2mr1497249166b.29.1798609864556; Tue, 29 Dec 2026
 21:51:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 23:51:03 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 05:49:28 +0000
In-Reply-To: <20261229042348.2413-1-nckcvckforwork@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com> <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ammar Muhammed <ammarnegm2023@gmail.com>
Date: Tue, 29 Dec 2026 23:51:03 -0600
X-Gm-Features: Aa3M54oTGCaBnrt-g1Xv1tB29WpPnhVLuZjinovasBD6-_xyf3_bjtJTs5B5GiA
Message-ID: <CAJR9_XS39F0S2oVXUU4bHk9E-GbE4T4hsiU=1oUYc0G1DZtnNQ@mail.gmail.com>
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering
 input device
To: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>, ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com, 
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Thanks for testing!
