Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326789;
	b=vCEok6uhoUNLHxgXo+41BQkinbYF/vir9EO9gq9LFWbV302CC6gHqlC41lpFDusqpVqP
	 wBTeTw1HxYuY9Pzt0mMW7gdw0kRZ9F+PIDV+3UxvIZ9LwPzr55NxNDgVyoB9UF+cB/R/E
	 dGl8DcX9qXo1ANY9DHq7pt8qO8fHWdLC4GyLXDR7MnfGK92w79D2f1j6dUU4KW11fRlxD
	 aVqRNSUKgStIH2gxsm6wVHzPYFJdsabRhfWrRjAmjkMnPt4132wy78x8foEWU6oMisBkC
	 OvlMWSsNASST05RbzRJ0Snudo1BhWT31qoFeoJL3SNwIDnzLWVLQywHWUx8Se5DaRuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
	b=DrMFUt0Oo562E1zYeu2bjQpj7BgiZqZAK3qeUNIy3KCoyrqEbVvbmSFWSwcxMxguT+7w
	 9u5gIbGRYCTWIQzyzCB6DO+fLaQjoLv012lAZtL7jvQ5eV75wOsHnQ0sMbLAGAbMJ/3e/
	 ASUIrsFgZYCQn5LcsrdbudB+DyeuQh52+CIHrexbTnXVakVGIN/+qzlueiYao/T1ZkCvj
	 3DIt7bay6rwdX/VuwMkGsWjKHUN6hHSGeMeRnAhygRsl0LI7uZe4xzQfpkhEVkD2eIcLU
	 S6w/dkO0AX65FB/l3ddAoVd1kAzyZBs0R0SYke1gnnXdaHmT+xLps3YeR88I9uBAJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u3i/PCX2";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB41D606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB41D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3i/PCX2
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5289469eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326788; x=1798931588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
        b=u3i/PCX29hRqKEaPiW6XXiYwTDc0eG4I/8zOC1qlWZDYv6oLxMQr3Q5l16gs13Ah5t
         DkhW3nF9vMidTOZm/yoEUgWIjzprneEKNmJm6nYmzf7CbefXL3vgyL94ffmjhGJbmHLR
         CA6Ma9bEuEvrtH8aink72VYVosfA4QkucDMOjzOx647GyVxYiSkLgOwvsSrOhHcr4242
         AawvGvR+riTNGiKy6B68V1rjjU8txRBlq9FVIzpSZ6iNnv0cXjAKNJLkIGgYkhRuCi0n
         5qh5F8/hmT7s6CVosUYTEY1MDGnJsGrvxRhkf7ik4dk8nmaJQZ50IMAGuPynqBSlOOJ4
         bWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326788; x=1798931588;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoH2yoSyEt/Z+eRr4YHtlMCCI8E28+vIOHzRG33axEw=;
        b=yro4dG4m9YWVGfu7GmFouvGwD381N6dRb/Esf5vx64/6spr1N+GeeE+erbeA3vpQ7w
         SB8qTP1Jo4M/H3m9hEXl7DZuZEjLbmkzZHWVvqiUtDQkgB0dpDR7hi0T2VKVrp3a4A2e
         aCuLNU6jtmPYliFheePZHolfOLG79dRFaAUATw4jicchTmvP/TW4PsmBZ4/VQ4O1IMX+
         2oz7BPqNXUfHk+byJ37yj72uD47z3wB5/7rO3C9pOXTjQHt90aSwUxscWazqQwVbp/YZ
         1eG1yOubCX4s0c/qsdv0moDkIBgMEDQ7jO29gLESVpPIqPwvmYDESlxheYmH4bYS7449
         l+EQ==
X-Forwarded-Encrypted: i=1; AL+hErHGTsc89D/4CvVO0M1VPicL4/T29+UNnyMZ/NIeVeYxZ+qrKhlMzKe4eiK9iFa3fXOtC7SvMEF7sPSKTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwn2dgITjIvj1nSMZ5Js4Dpz5QJYLqrtj3pJP2zJ4A+/ovn+Uv
	/7bLSGAKu+rYDWJe6efkc4yqw125AMa43v+rK/0J/zPl/FTF30ZRiprUtbqRlcYmT5wwSQ==
X-Gm-Gg: AZFdTZc2rymvLMVbh4q+QPnZPC942xgdQ18i+NO1yvyr72vq5rhz6izfEnW7KS7fne4
	WLq8DXZp28kF+/BV5eKsfElRLhx63/m+e2g2pytakiMthJXq5xwfjE+STaluJH718FkyXAkjVX+
	ejiGAAznkmFvRJMXrdOqxuQAXzkH8S4yLu/S57X6xgArNuZFJ/evyz7qJ/gXxbWb+BguJGYgcb1
	NJzdcHmJR9Uc972TJIwRaL0IZjJrNOqjkNj5bruicU+hemsz4VCYG2f/g6kswBaDSer+Q1+0HO9
	ZCnt8JQGBCGLTFOq+ehzbc0/dT7b0nh5x3EEQs4GMMZE62eIPBwi+ekyvc3C68CQ8A2Vgvk3iFR
	A2tDpIh6SLcSLPzcDfq7uxM4t7yKehh7OlgX6tbGmsKWVHJXD5P49Z486aiSlbjczW69YzNgzUp
	G10uHOPPbz8Wv6lRTQxK/l0907PN9khN4Qu3/499O5n1UB/T/veK0gIcnOcWRPfrbHqjm2WADXC
	04o8Oku1oWY6pNbjJu0L67Ua4QlVwFds+DUz+cbGxUyRlIHNkwkqvauzfa3FnlVHemV/7FbhcpG
	H67jOdq2E7thsdHB4gKMVGsDq3S+Ek+Do8y9f9rG2SCZ3Wbcg3qLXkxZZFw4xVTUOqcxxjI1VTo
	qcQTzP1SDfz4t8VIPPmkjJigas2r3FGODEFndV02NQKd40vhHhWM2dVCjFHTSk8okhzweU/vWzY
	qfgjUIMQNn1GDsLRYgsM7veF7I+RxzJ0rrBOIyN9d9sFJl98mLmZqhVRj2U/ZHN4aIOs5EWSzxD
	ktnnTQsmNl0x3FDnnSJlgWTr5ThY2awbRWjyXjpay8=
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr25501147eec.14.1798326787753;
        Sat, 26 Dec 2026 15:13:07 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm37063651eec.23.2026.12.26.15.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:13:07 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: Guillaume Casal <guillaume.casal.42@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 20:13:04 -0300
Subject: Re: [PATCH v3 0/4] input: force feedback for trigger rumble motors
Message-ID: <20261226-ff-trigger-rumble-xpad-0@gmail.com>
In-Reply-To: <20260731054159.1982164-1-guillaume.casal.42@gmail.com>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com>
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

Hi Guillaume,

Thanks for this series! I help maintain xone, an out-of-tree driver for
Xbox controllers, and our users have been asking for this too.

I tested v3 on top of 7.4-rc7 with an Xbox Series X|S controller
(045e:0b12) on USB, in a VM with KASAN and lockdep enabled. No in-tree
driver uses the new effect yet, so I added it to xpad. The patch follows
as a reply. Feel free to add it to your series if you like.

These are the motor values xpad sent, captured with usbmon (0-127):

                                    triggers      main motors
  left trigger only                 L=127 R=0     L=0   R=0
  right trigger only                L=0   R=127   L=0   R=0
  both triggers at 50%              L=64  R=64    L=0   R=0
  FF_RUMBLE, rest of union is 0xaa  L=0   R=0     L=127 R=127
  FF_RUMBLE, left trigger joins     L=127 R=0     L=78  R=78
    ... after FF_RUMBLE has ended   L=127 R=0     L=0   R=0

I also held the controller: only the requested trigger vibrated, on the
correct side. The motors were set back to 0 when the effects ended, and
when the device was closed while an effect was playing. KASAN and lockdep
didn't report anything.

It also worked with a small change to SDL's evdev backend, using
SDL_RumbleGamepadTriggers(), and with a modified xone. I'd send the SDL
change once the API is in the kernel.

For patches 1 and 2:

Tested-by: Gabriel Aguiar <gabrielaguiar96@gmail.com>

Dmitry, is there anything missing for this API to be accepted?

Thanks,
Gabriel
