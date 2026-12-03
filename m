Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305097;
	b=s27XN/8yTYweHT793MK/4b6uvqcB3rHetAdqJ8O2pOQj+oaDaKGDZnDgk8UYKqCkJV8h
	 VR6jbyFH2rMd2TZwPXknLrI7OMKXqYzZQFxpZAanrTEYQRXHGXd6mlpZnp7CXm7rs02ZJ
	 utzzQuG2WaPzHTWqbIkMZ9JoTZp0ihPGEkEM6AfOfpmIQ3xAz+P8NHk+gPLyXxkkNlT/f
	 xorhMnPDrfCSMFLJLdLqlaMvkJqUsh33Qmaie3pqfzXF56iNitvzt2KrkxyUHWRXzuFdB
	 Ox16p4L/ubd1MsMBTE355KMoAwLsTFB7E+8pXmtdUXISqr9fbFhRB+fiiz9RnYU9ugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
	b=WLVemq/S02FTXBzn2PY+zWG+4oduiR5WssSTqp6gPlX5AX8TQ5+nwREAt+SFflR5qHr/
	 ck79QtnvbSF9xBJTLr6B292w3bS9FTuzA3a1Ny5Ad7ZEd7N/hZAxKpQvVr1g4Vldc/FPL
	 os/rOp5dW7PQ9IBrHXagg1N/xOvHdjaNVAFO4ywJh6VzlFVxvc0nlgahk6psFMgty1TRo
	 aHo6dmi2ghlfy8J5Lrn0NKTu/Vr45lIUqtOOAcW1NB5TtE281kM/viTf6Wt5fmuAKXjPu
	 aqGT0ZCoLWlJ0doyz1KD2otHLFLJpkSq7SGrhQdjUIxQ9rxXaXUN53G7CPYxJFM/mfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12690606A32F
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12690606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so118534855e9.1
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 05:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=zlv0N4OGQE5qeRAFJOq3M1aV3f4y1H1JfPIbijUVHiBiuWluPDHd9pHqNGwK2Jn+Z+
         GeWmYcyoGXy9kErwxKA6KqVOx8neyx8vyhw+nniA3TmGUreyWvHzn5wQlS1LSF8S3q8h
         ssm88LU2EchDnIMPZaoPe7WJouPsqwaTSlwAYy020W/nrf18JaKu9I07XjmF0cBjOW1d
         l//AqLvaj4Dbmq5QtJ73TJI0+XA4cLTkv6WfYU+c2XHfEAssJlb4kNE9Kn8+iy0KhCcb
         4wDYV03Z2QMILch1Pga97zxi436zhwYTZAfyFaypMSS9Hn9+9x+4FbVOO5re/4QyQOj8
         U2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305095; x=1796909895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=sCD4oZ4D6x7n9YXA95JP0Icf5SgwfmZoQzd4VBAMYmdjKT8heVTb47PrY+t10bCXcB
         A9C/mRHMmQ6cpLbGKdMXLYaC4HnoaTJnA8SwdvahkYmDhj1ns9QkwxSRZbE0y64GFpqD
         LdWcGbAnHD7e5V5ckNj9u3LReeYSKn+QRCABrN9+i8TPrg3n05Iu1ZMjT2iBAgwL3+43
         v7jUAiJG6WasvJC6Ey4ANrDi4NrOLHePYezUjsBjNynel9dc7dBB6gvEtobb1G471F5m
         /HAdrttiYx2eqM6qcrlOdghyWn0oDi5fiq9Cl9tyhGtrvunI3RxKMB7lSq8PAJauN4V6
         KWVg==
X-Forwarded-Encrypted: i=1; AL+hErHMUPXFrRgCDVpNtg7MM8sbmr1ks5Zql0nxMYKL+75KT7pM85CrGHQp3WU61fl/Ni/rkqT0CbBruqcG6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0hoh6nbT5pNkq9xD4/Tv3eMuYq+s3ZWVD1uXMzIJRRp4dPMiy
	y9hWN7GZHTXTWNFJNEk/xSAy57blYqzlJsB2hmnrmgXS6XYfX9AD/pal
X-Gm-Gg: AZFdTZdaUm+qSPNcdj5sdz1VyaSW9nAebOq6cxzrdESBwRsJkwYbYjTbxkoMg7PShS8
	DvVjHPioWLUpUy2mFsnQ86siKAzA7X0tXxBVm2ePo5W4ZjIpsaKgrlLx9Nu4AxuNrQWA/B7PGHG
	ytfNMsxAVLOfCJFm2fICpn5qlph1lm/BHZeZ32Eh49V9AdWvNCvfAaK3mftyalhslIC8bdVrh0q
	aZ9F3B0pzsmpMj6w7NAFtAqOB9fBWZZqya0djALQjfjq2GqBjo+2r3qWxTvk2MpZ2pZi3LPs+ig
	nrhB2lFU0jtYWeimQW6rjl0ipu/uuYyUPZfur9J3voNVLxNOSYGR54DoUlDhAWBi2MTWAOEijAA
	CNr3Q2gFHAzlqm6lcFQBh9dPU/tAUCWow9oBOPc5tEDr0gzqeKL9h8gLSTYUn5qNZgGWJKWkIyD
	KJInu7SmI6tE8tBDIu1vTZg3IjTP05UqXKYKavVxtRoVjzDRWBl8itAuvTrR2ODfN+z9a+dqwOY
	DOThcl1/4SGJryN/sL9w0UUiKYOGbXgnrPYAAyuPEDyH+1jBEMsZjYaTk04QMUXuWA+8moj7hAq
	qa0PdBwXTh1uN40YJbWYxgrpI/hoB4IQLVWZFKfE9BcOvH7mpUVeQmKdmY3eb6uCHYjb/RimVzq
	FAH2NTP+DE2UWgTjBJj7Qmjk=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318;
        Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu. [89.148.88.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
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

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
