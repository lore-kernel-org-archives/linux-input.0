Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072822;
	b=U+fayM0UwDAdMxygsNTnhTRLVhJhMiJPnBv22uM9kDkf3hdJZ2/84qwwPd5javjFzFg2
	 Caq40LOvHmjFT4v8kMt/ih5bo3IPyCfuuLd20Fhieme9TQyo4UsPoRb+sL+WBuvmBld7M
	 l+UY0fAiKzgO52ofkVGgVam/Yci2u2lDGX48boY8dbVTbuCguZ9PsVMTVSnul5Et3VFX2
	 djMNkTxqXJpr+cWyv6MuMDL+Ge0lRTcXwDuHtOtk21QMBskwK3PRcchhODqWfC+qDbbMT
	 QALF/9rD0otI76PhJV0izZI3wXxx08xdVAs8bkgxiA8c6RPAWFkjotZv25TJJqNbJaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
	b=cJ1Z+yDjU5gVrJWWJOaf1GghxBnhvHlbFvC5RzhJ/Ika0u6uCJaWiTYOtc4/ypUgtTPW
	 F5/ko9CLEphHJ32mJveGjVbrERqdskrSNZE5WakRjKD/YTRnNy/WS6VgIKxDF+TwcO9TI
	 Qe7iORU/eyagK/K8vIdE39U6sjdyUSi81pSD7TLb6y3M/oVfsvhUCkDvJO88TUJsz1jfo
	 YfFTeLcr/KMJb/YSrRdh7+Wjrvvk6q/KYYigbjJNCK4fWREca+CGyfgNbD6Y3NQI9T4PL
	 yBlbnbrOQMGCazasLbT0Imr7QILBC9tR9P58J4KRiMMnDuiui5w4+wnrCu5r5AJ3WYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5Yqvfhr;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DB4606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 00:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5Yqvfhr
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-721abbc688fso816986eaf.3
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 16:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072821; x=1798677621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
        b=H5Yqvfhrc9wO8v2bQt6Fom7spKmk1kog0x/faTxCtmOhbXtLWXpUlhcL6QCytVyjQu
         z5dRCZ2gESBwTQKE3Fh+YXTlgDv73XD14yLf5zovXXcMPHEuXuBAm6VAKurhaGH7esH6
         hv9ABahyMKOwRVcdU+RTJpiF6lWzqMvpTSmzWXt2FGEjXbX4ooOVSPAbcbHdG+l7idBL
         PJD4xJx761/wVcTmwo8R4u3L/0mxdrl4+4/cgIWITDBtOLmT/K+0CzLhznTxv/ejIpL3
         /w1T7Vylg0Xg/gtl06Rjvs+0RuTusSq6QD/0UB7cOvEO5hwDilRKS7s5du16mKMGjlVg
         yK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072821; x=1798677621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bk6ObQPcoEyKK9phkm0MTRrEWsKjPwRDncUs7oFuN4c=;
        b=Kv2m1H00fX/8Uk5feyTYVFYaP9Ri9Ov5jwEEKM64Yc/4D0SLdxgmQnIWHkWyG6XcF7
         hJfgFQKku8uIOrsShbHaELuci/nD1uggiWm9XvanDIUZBeG/z55rnlikTWUOKLhayip4
         OPixprFhfSZZNLN0HshuSQeIPoNt/uVzeRJZYjAMp9eWNKdS1DUQqMBFE2upodo1DBb4
         KqUjRMYPfip1vQ3vd2g7L8wsuluJHvnc2jQQsfe/kGLBf+h6hXch4JAt9P2zob0nIHoZ
         kNOQgWpRptRdgh3mCIVqpztRQRc7tXx39nLlaNbet/nXrjY6c+jjHU1kaNoQQfZFtjGA
         s0sQ==
X-Forwarded-Encrypted: i=1; AL+hErHw7xGqMzM2OtzA4C85gjFNataosSTMWoi08VevRS0MRcNxxCRXCd/p//HHECBJrQbCJL/CkwppZQY7PA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHW04lx+NDl2EbHgv5+wTQLSpXq7KIor1/j7V5JJjfoHcE2420f
	/UsUvXp7N1uuc6d7KdMjtrisOgV0Pr0cBzIcJ/cxP8Wzl6c8N7fIgMoh
X-Gm-Gg: AZFdTZfTRa8kVS/PInTIiEEBnjsF6vir4x+pi+mB60MhSRs4cvC0U/IKfwWn4PUy/Rt
	FXoa9oME9QEpo88rDNGKOVXx2kGhDbq2vQcCSSb1rSahtDMMn3vMVxtKIHVoSu4B4Zr+FGQvqKx
	B0oElfwoILrCsxHM40hR6fG9i3A5axEToew59Qkd/5LXgFFBKYl7J716VblLRHBXD96VJMSXnCj
	vuJHyHm0+B8YtHLdC3SsB75soC2iPKo0tLVNYX4WtJoKpibeaa/7EF9Nr9dI3I+eVTm45Sq/Cpp
	b7nNdz5zp3OBpwsheP6jP2iodrejRwDDotQnaku0UkuVxIWqiEOliUfRR3NmKILb+jBViaqIoc5
	gNUQjv2GM2eGQBtbP+Ai9NkkqpFmssar8U3Jn2THyLcPFwgYjla4DxwAJM8l0Jf7j1NwZKVaRX9
	fwl2MGEllxeEL+geGdHfYP+LaO926pudFhto7lNK+PDazJYj+cgr/AEk6xRZ+FRJBcDMTeK4Kjt
	fw1hxf47iZX3yDtKLix9CJdLiLDw4ONg2NGWi8S27iPVys/OFNqJNTR00hQw5FtRA8HOcWeT0Xn
	tVe4E5ERDZaBYLdgpzSLwd0ejFXNEtYFj8F7agd8KyacNVKd1Uj7IeLvG6KggDD8Go0ZWa4UwaG
	IX2pqwxNEdGKMEOUAgu+Hyjrvj9MliMgFSBIERJtEdpUnZ62WHQ==
X-Received: by 2002:a05:6820:206:b0:71b:87ac:6eda with SMTP id 006d021491bc7-73ac80796camr5210422eaf.73.1798072821114;
        Wed, 23 Dec 2026 16:40:21 -0800 (PST)
Received: from overlord (c-24-7-196-50.hsd1.mn.comcast.net. [24.7.196.50])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm11127571eaf.4.2026.12.23.16.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:40:20 -0800 (PST)
From: jasmeet.bhatia.us@gmail.com
To: matti.paksula@gmail.com
Cc: bentiss@kernel.org,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jasmeet Bhatia <jasmeet.bhatia.us@gmail.com>
Subject: Re: [PATCH] HID: multitouch: handle empty feature report response in mt_get_feature()
Date: Wed, 23 Dec 2026 16:39:54 -0800
Message-ID: <20261224003954.20184-1-jasmeet.bhatia.us@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261206100347.6-1-matti.paksula@gmail.com>
References: <20261206100347.6-1-matti.paksula@gmail.com>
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

From: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>

Hi Matti,

I independently reproduced this issue on a Framework Laptop 16
with an AMD Ryzen AI 300 processor and a PixArt touchpad.

Hardware and software:
- Touchpad: PIXA3854:00 (093A:0274)
- BIOS: 04.02
- Kernel: 7.3.10-arch1-1

Using bpftrace, I confirmed that hid_hw_raw_request() returns
zero bytes when requesting feature report 0x0b, with a requested
length of 257 bytes.

The HID report descriptor confirms that this report corresponds
to the Windows certification blob (usage 0xff0000c5).

I applied your patch to the corresponding Arch kernel source
and rebuilt the hid-multitouch module.

The results of testing were:

Original module:
  Returned feature report did not match the request

Patched module:
  empty feature report 11

Original module restored:
  Returned feature report did not match the request

Cursor movement, clicking, scrolling, and multitouch gestures
all worked normally with the patched module.

This confirms that the issue also affects the PixArt touchpad
on the Framework Laptop 16 and that your patch correctly
handles the empty feature response on this hardware.

Tested-by: Jasmeet (Jazz) Bhatia <jasmeet.bhatia.us@gmail.com>

Thanks,
Jazz
