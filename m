Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359512;
	b=lK0YFi8gqfUIHPwj5CSvIOz/Y9U/CZS9DmstpRhgWkCxb9hJmc3bR1tfjG81A/BCpyuY
	 F9lkKooOy56QU4BkBdD3hRD3QSyAecdsHjbHb9pbsTi9C7fswp1jWMNeQbW4AmFy4upBG
	 sSf2o4T51my6XJErQDYlj82cBR1mwbzyVDpueCl9yDzytM5Nl2ebnNBbCqzGEQTXBYcxw
	 h1Q2I4pqb4pIlB9Xea18i5fL340ZR4Z9PUdEyRDdnOSYQl3a31dELf3yn2Z+mjGCD5vr+
	 4YVzgd6k1JoQFDIScuktv5UNBH6TGGGJ33i7fEaqaau1606Nau+1dvPu/5YlWDFnCKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UWl1ltLuhbxiJJOg0PNq1fD2WGLtL3c9ITuzvMk/a5I=;
	b=LQ8GsVy1rXPpiaCqCjoX4RO4bpxdp0ZwOLWch7bqS4jJCZyYh3bVztcsl+I6425iPp5Y
	 pfhBFddXvfqTy/N7LMDjMfu0E4KpSVVqGarWRUDxaDJ6/3jPtaCiLWsYkA+VT8+jvWqhq
	 dTkL3LwtsZ7YcyVZSI1RL5+PJ29JbwS1e+By5Mejh8OsfJzerQYp4nSbnkc6aBoMCs40W
	 j1vpFtSl+qkqE+kfUW7M//ykDAp/gIUa195OMXpYlX+3vR3tUGnKmP2U4oEVHrX1j6xxt
	 AZKLPsDbT8SDIL223l6BsOsSChTGa+IsUHDHMOKrpSSNJVRcmH7GSN08+GBFY5SE1Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0VIOJNC;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B829E606A685
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B829E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0VIOJNC
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so1136362c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359511; x=1797964311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWl1ltLuhbxiJJOg0PNq1fD2WGLtL3c9ITuzvMk/a5I=;
        b=R0VIOJNCIaIR95KgzCQH2Ef99TFCZYcE1f6L5Xy2BmIQ9Uh5JXiFciM4wWsjksUbo1
         Js0q71CUW1Gx0vHTzyv4B/0I1Kx4TLPqHo94eWlIwtanUBn/RvSENTmlU5h66QeYR9mm
         pa9Vvfb+r+gvhrWweDn5PvXeOxugodcviqh7dTOZMx/k8VczDXu36iy0Ly8taPUHhQ7Y
         DpVoyaQshvQZHsoXzInaCyXlgDQn6k6Lew/FbevSNkslYS7HNp5WV2Vv0yggQhobtpEn
         9Q/beyeNAQkf6AemdiYQhI+swsumyxCUr4n//FaU3AQ5XHxk9GvWiJuoT25fTbR93Fvd
         cgWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359511; x=1797964311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWl1ltLuhbxiJJOg0PNq1fD2WGLtL3c9ITuzvMk/a5I=;
        b=a+sJ1FuCbMhJ419lj8/6OZ3gXFuHBJT9kuP3PTA6mXJt3m72gRTowoYur0tOI0SFWH
         ISRFgcudTgKu0Qnuwehomt5BBi4pOBXeYxoihgeQs4ggOnznRVaDZJEGugTFdLpqPd1x
         +MNgwdnp8FzDxBJ+Vx0BPTvLrKt7xe675Tiivgx5jZtEYAeFE5rf6dgNXmwflOtIY4xK
         2LGcbL0vOQPzJhEjiEp5komXgvEghN1BkxW2UQlslT5YM4kT+4BJsWhvHFkiI0qVMsW/
         dzcPpsF37bhWqtjJoz/bm8x3iTLZZGN00F3v2PF8o5EnQ7eBf8Kioe2kbsXSRaJ9Vfgw
         413w==
X-Gm-Message-State: AB4q+uGarN16Eyz5DVUKCziDflGbYy+DPOTdzTUQZjNG1x8T9DPc9QuD
	s0swD/ZyX5LGx68yTjfPGbkBg0nQ+pnt2iid2L7NDXqT+KIU2Cq+CSI8
X-Gm-Gg: AZFdTZfItiu2T2kwzDDmuUVi8w59bhdGfIAncZKPqb7oUaiCZHi3n6DIGv4Ysm5ABUT
	CksjubeS2JuYyZVtw4k/7zjQMillmlMRbX8fhhW1dag2I1FhlDlXz3DhxWRCRpJAbCoBs/46WLo
	QjuOklnwGjdNOcDoAgrVLZMbTs4aKYasuGlUJr82L6Ku6SG7oc/CS9CJsJFoK0qWwLVKFHvelBA
	4C5UaHMwBP6mW4r30sDKYOhEow+bpd2c0MPrfyHNqzblcNIwc5lnZQeo56rgg7c4mbDaKCZ398l
	GbRTGjnwAab5D0Nm2vcXeHBVq9dkNnWFqbXRxeXUAS2dIsmkLnOVo0PXn5b9AkFQbwe9UzVC4Pg
	dUhGCq90x9wqYVV7GkYF6wcyVqzSZvbtR0EVoDy+q44MkcD8pifUVTuuciQJmGZIKPDn48+TxY2
	gjr/CPWMo9QOdhXN6FzbN0ne8FcKP0kBtt/KuSkD4clWDOLhU0QRJ+/OHsP2tgrYDx3tnDUFoft
	4lFOTI1mX50Iv2n+sS5gmPq7ooJF3OQF/xZbSu30u9JEvMPU2ZMwuz/Hk3NDjGuRb6Up8GzSb0W
	XoBXO0kRoYvVkocumP1wFUJPIo9r/2i4L5SxJdJfMnv60h/wsDyeLkZkXnELlogoBHnvAEamHQ9
	J26ffjPwo8uYjg5kFLorRI0+hMO7bJg==
X-Received: by 2002:a05:7023:e61:10b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1b858f4d709mr305856c88.15.1797359510565;
        Tue, 15 Dec 2026 10:31:50 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm5448253c88.13.2026.12.15.10.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:31:50 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Ana Veto <green.koala2979@fastmail.com>
Cc: linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	kenhou@kenhou.net
Subject: Re: [PATCH v6] HID: hid-msi: Send a uevent when the MCU changes the mode by itself
Date: Tue, 15 Dec 2026 10:31:40 -0800
Message-ID: <20261215183142.777920-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214020148.29140-1-green.koala2979@fastmail.com>
References: 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ana,

I posted v4 of my suspend, resume and ROM commit series:
https://lore.kernel.org/linux-input/20261215181251.742256-1-derekjohn.clark@gmail.com/
I've asked Kenhou to rebase his ACK guard as v7 on top of it. Please wait
on his v7, then rebase on top of it. That should be the final order for
Jiri when merging.

One hunk of your v6 moves against my v4: in claw_remove() the commit
attribute group removal now sits between the registered-flag clears and
the gamepad group removal, so anchor the cancel_delayed_work_sync() for
the mode_event after that block.

Thanks,
Derek
