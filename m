Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488778;
	b=XBwX3y9wgrUNKyRQjjBLNn8v2snAcH556CahjgVzcunoMs7ptFsfEWZXt3istalfT6Bh
	 QopJwyrVK8xSN2UHMFPFvPrWXnj62mK3n/Pj43KQOUJDX90dRCnoZ5p/OBdVLuzJSiuv0
	 bRTDOmgY9/ncE+fZqps8r9V/pYhq5PJjvPwECWipM95p8yEGOdJfMGP5F9cVUBz/H9xaZ
	 q9DYSB43fDtlXTFSUDTBK/Mtk2rb+OzziiGLA7/W0HR3iXXiNeFPXP4oaw55l9R8KCqCn
	 LtImYLZYqYf46LjxIJg1zh+IimXGOUog7GvmYYHc2zpV/lmCh/bA/a95CN+hMQ3Qnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
	b=VNGsLJSqGwhnsoGJIuuj7+jk2mMdTR0jKKhFFlmbVVHeZhqBqXJjc7orVu3+T6AX4HFX
	 ckj4jKpw5fWthz4LEe7i4CWw95N7SV9LwXw4J0qM0DsKwrJ9DxW3HjDD9GwAGbmoB9Je7
	 QS4IiS9NntiB/3nSwqCDqM/C5vdATm8eAjLGWnhC0gSbTWBbJTUcs8NvouqpQ7w/FtkvZ
	 +AYha0uLYvRmrV8aPb40Vc3BXY0nSpRM6K5quzU97quK9aKP9VFA4fbpm0wVC60bkqO2l
	 ORh5HgqBFLBxZssdI1Abz1msmLPvrrXN9+FpA0It6PBFeOPUI7FVQliz1HLTboFd8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28685606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 06:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28685606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PeMPIaXV
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so44002a91.0
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 22:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797488777; x=1798093577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=PeMPIaXVmmeIshxq7CR8MHyjPS3/G+r0HOn81kKvxNPXrXWZZrTDiTEaKsnuKeQhgs
         EVFu0xW8Vc18IzEo9eiFzofk5s2hTHyzy7UM6Ib7NePxfdvHHbeqpEJo2DNnhw3jWafi
         nrlIKXmrN4tGBsPZK/ttla+nJnBBWKLmIoCeZjfsSkvdy5hAuA4aNfV5By9EztuxP+jc
         vgRi2vYFpvYRuHtj2C1TmznvMOaVoc7SJ1WGfreYw8A9D4I4nRpyDVrt79T9gJzn3Z/+
         55xPi1eiw/SFIFmiDCU941953TOwjT8vRn5dI70LxCi5hJcOs+28KVuVu3um9+kUwvJQ
         g/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488777; x=1798093577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PS3j7Co6nfQmGAwscNSf+pieTsmpKrpPEQ9a/6VPzYU=;
        b=Q+vUbTWijQcFiPefHGh1gVsC8weKvjJbDPiED9+4lh0T6wkVY9NlvNIS1lwsv7B3J1
         g6UWEIl9KnpJCQszvzEWJnriDe/twtpY5kPeU7ls8lcnnyUIfeBLZbh+aB96b989vcuO
         /6BF5E/Xq9Xdcy4MkdAHD3zDHw6PxCRDApD//baav+a1wtgMmeWfXUjmDO3rXZQmK40t
         ouPMYy57KjXwglBAkejDIeWJNiBxBvZ1EyKBL1Z/hYUH8FE1IwPW+izUgWOkKqEdk5WT
         RCiuy2NK6vu5GmAHDwfHw0ULhbrl6/g9PshMmiVwKxffuysSw+bR9qjQZjWfE8L7IRKW
         l76Q==
X-Forwarded-Encrypted: i=1; AL+hErElVgGKcwce6fc09H59b948y3/Hb+Wfmjop9xXgXGG0dgoGAVbUz+RyLV2dliXISm1hvIGUBS6z6HG7MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwOlX7J3L3NVEtaQBQ61RD25xL9Zdkdvd2VioybhUTbuUhAzJi
	AwWZ9ZQ/xW/nrae4ijy3a19py2cu6Xl8HTl+hB5DYPLpQnIASSjke0A/
X-Gm-Gg: AZFdTZd1O9DOVqMDgE0bf1oushyfs5smZclgSnNfEglEupd2vLtEb0KzW2+bjk8ei3v
	G/S7cijFzGrZevA0XelFcb7sBijs9NC+dlF0bW5S2uOYpKS7nIslcnd9IX6uXKJj/qx9QC5QAmD
	JQ4glxYojAvq7xmWl0MiUW9xNwRSGkku6xfUNSj0EBG4zWdGVlXb2hasfhfk5kOvaj3xctXulVI
	7lHE4BhlKCUCzHIDAipt3G9zSLqAGmh11XmoOBq+xCAZZMxcqb3Mw7dt0hdyBdDO+8BBIn8oBQv
	89yHu/oPu2P77x9VF/hshiuUWF3sOc13AKt1ZeFSQT2Dkd4dVYdcS2Ku8wozLiu2ibzLBdh8grm
	L4NwPce+mLP8n6gUXn21K30mguguZpn8bdCevE5rMu7CfEjx4gm4Tr1a6QRF/+QZwt5me3AQwev
	2p9blqsuBrM9f1vkgUAqDESQ5KHWSXWYGmbRr2qqLekD4tfsAaQ8R24zI9Qi56d7K7qFV4s3kJJ
	7Pp6Y9KBMOWLnata5CbF2b04MltCj2TSTKHKu7AXpORHsKdetC+5L2z4u5t8R3xhyHE+P1vdI0Z
	1OXrq6o0efAtRHsXyucgnIrU4mkF2IQa7I0lN1oz5y2G7+0E/RQyrQ==
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr1096148a91.0.1797488777174;
        Wed, 16 Dec 2026 22:26:17 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94580ca11sm5400686a91.0.2026.12.16.22.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:26:16 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: devnull+armandas.kvietkus.proton.me@kernel.org
Cc: armandas.kvietkus@proton.me,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	griffin.kroah@fairphone.com,
	krzk+dt@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	u.kleine-koenig@baylibre.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>
Subject: Re: [PATCH v3 2/2] Input: aw8697 - Add Awinic AW8697 haptics driver
Date: Thu, 17 Dec 2026 14:26:02 +0800
Message-ID: <20261217062602.138576-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
References: <20261013-mainlining-v3-2-fca981f62b57@proton.me>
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

Hi Armandas,

On Tue, 13 Oct 2026 16:42:46 +0200, Armandas wrote:
>Add a driver for the Awinic AW8697 LRA haptic driver IC. It supports
>FF_RUMBLE and calibrates the LRA resonance at probe.
>
>Based on the aw86927 driver.
>
>Tested on a Xiaomi POCO F3.
>
>Signed-off-by: Armandas Kvietkus <armandas.kvietkus@proton.me>

Thank you for this driver. I have tested on my OnePlus 8T and it just
works!

Tested-by: Jianfeng Liu <liujianfeng1994@gmail.com>

Best regards,
Jianfeng
