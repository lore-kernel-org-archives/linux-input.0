Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251512;
	b=3ctEMrcUJ67IYX241B7EaS01ab0SHbleuD/HyV/PRMwtsNOv8VuOLMX7nhjSHPG5Ff2+
	 JDKTUb5nWOwqT7ITAmXNm1BVrp7K6WAhfJNleRbNXU+G3M7BaSEvFO2pnbrtFTWNA1iYE
	 47yHsFJPHE39gEaQY9WLTwRhX7C1HCyL0AIkcuBUl2ugk502+Zq3QKU8rB+oggiu/OHOs
	 rgaFOtQP2VTYb8ALuadgk+zstEo38hQqcTPr8lbKZTqEF0+ujnOOYzgMs244Ru9AhCfVG
	 foUkfBhQsalct5IQS1mGaFstpBZzi72UsJvfSF4yhsDqMYR62pUQ43rVcDk3sm0Gkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
	b=qYa1GEGkqrSz+fKePPaqPbZq7R5CTLo79eIskiUKHxAxCd7Owo+WBv2JD4WfcAuGD5mL
	 voxs/dPC/mIeo2CQLw7YZd2OnjRrVA0Ol75urKXEwelclCx749xF4+pLagRd7zC6UDyKZ
	 ZGXoZXy5a44BGIPbXKa34WgE9k/jMKEL23vBHs/1tUPtWtPf2CdtUN4Ylhkh1DiHll/3Y
	 MNqISG6Fd3IbGXdl11epOm7q8cl2dy8HX+dEo2OvEHt/KuvjWPURpVc66zVHq8yutLVHN
	 U22jOGmEGi6mQwQrrSiU26yWYyNpXEK8ADGuUJIQhMwEHzQ5LA6oSeXKTHPWgpemYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37213606A326
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37213606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyMxMVoP
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b7839816d1so3777114c88.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251511; x=1798856311; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=WyMxMVoPwPEBMsU6p6zp89tVYkOOu7mRO8SPh8EhFWN39//Qx1jCgpVgS9VOuJVT9/
         vtzhXH5wTto/7g4ArIml3zhtk3DfhnmiviyB1tGcdUnf+VsBjrkQCgh9WuUQPAWP2LYg
         7d5DsksSX+6O/DbQebZKot2QCzAilWbnWbzd2+9XHoLsI+mSesBw+VduEwjYYGiWhY/h
         pjYPhjXjZ7mt4/bHhI0+boLI0EFLT44327IIlzGQV8Lp+w6XJZjE+gAwOhSS7X3qGIDU
         KRSon0+4OTXJFs8aN/HivuQm1DEptuLN4bqSTwJdbrLJfFuz8f5368yAI655aC2C+gZM
         5qpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251511; x=1798856311;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhaxGaV+qCjP3rfk9Dl+pbQoyLLxdiSUQ7vU9oe/GDw=;
        b=GaVJhsi5G0VsnR1ibbwgpCDhvIEmHCgMUUOF/q7RHqi5sZ0pz2/za4yjFWbWCyCuPG
         jfCF1AhbX8AEVjJf8v7RaVvfH4fip3AX+LaTOc2U2FYTIzf6nD+2/lo9FA8G6y9c5Q2F
         4bGCa5/ar4zNJQdMBWYQZW/yfJyKJWoqqIqEzxrciJsWoePC3/UTxKYeq8jJt0IraLWA
         dUYgYNRgiaRQNm6hAr6UXzAO895ySudk+38tkpoz3TNm824XO/8ix+JIju1iSOqQZ79w
         rZTMobfQwoGAv5V0CJus+uYo6Gw3AbtMAW+SS5JrOUPSFPA5fgGjrmJr0zrIH3j2RN2q
         jpEg==
X-Forwarded-Encrypted: i=1; AL+hErGVWDQsbP3vw0yDU2JP/kYFgpH5upUktcf0nM+zs0acqSMzxeIjn8pu7UzP18QHEFo+3jzwsjrlo14EXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Kim9T7yTuuYWi/YZ/yYkU3/KBN8vL+T1G1TMKpYdXs1Y2PgL
	SJ5P/NXVDmJo5xNVa/yOl3/nTph5g8H3B814YpsW7s+daIkXGD6ir/jRkvZJ/g==
X-Gm-Gg: AZFdTZfFAbR2MUMrNJ23Eq2/lI1lX0GRX9+ZUlndJ5mCzzE3IwqvrPeoQvVIVldKz5G
	EJvBQhL0RC0mZwHSPHu/t8KC13K5TEDrTkN3DyKQ7teey1/FgTh4a91mvK+3gIgI4Mn8eYbqLFN
	BNOUi0CUAFfsf1dyLs+/R/fpqlcz8ukyK5M3BRQphD2JSSwsyOyfitN9P6JkqBoI8eu5x93O783
	F92dYtneG43hX5yGcBjGc+XVOEupOloLHIdPWLfpUjhYPBpcsageDIhafuYPRpn+1zYHvCXkqSI
	L9hpemxbEnR1ETyEM76fJLYCq9gTX8HkFSGWnZBHqWfi7406VooctqbYWYAJHEZexR/6hucbGpl
	k82x5Qm5ZVIdDGen3DMXocEwqcNGwwkHDjDnY7DQZG6iz7lTRVQRToTglX5TRXeGWLEve/dKcMv
	ddCM0ce2P3hA1FN+cj0G6eUtYUjd3Y2ZnoZHZJarOE5r2p+MqBOfTJDCOVLReBUxRYcrRd/Z49M
	ac/Da9kyeLQtTs02p7GPJd3oce2BukD6rz3ClltWd6P8PruVuL7tm+VSlV02GchYUl5RcwKnIQA
	GXXY0miPXIn3s4MB7oLk7akqqnXh39Z22Rl+3546nFZM/jZ9kYQQQpO95S8MMD/FDCmar7QIgLm
	zAk0yZOkqgF8aOjc=
X-Received: by 2002:a05:7023:e46:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1c9b8c29d6emr13269914c88.20.1798251511334;
        Fri, 25 Dec 2026 18:18:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm52351519c88.4.2026.12.25.18.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:18:30 -0800 (PST)
Date: Fri, 25 Dec 2026 18:18:28 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/5] Input: hynitron-cst816x: respect touchscreen DT
 properties
Message-ID: <ay8j8JMdFdqUBDdX@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>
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
In-Reply-To: <9e3cca6e6f43c886c58d9258fca4ad19cff066b4.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:11:28PM +0100, Daniel Golle wrote:
> Parse common touchscreen properties and use touchscreen_report_pos()
> instead of reporting raw absolute position.
> 
> This makes the driver respect the touchscreen-min-x/y,
> touchscreen-size-x/y, touchscreen-fuzz-x/y, touchscreen-inverted-x/y
> and touchscreen-swapped-x-y properties.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
