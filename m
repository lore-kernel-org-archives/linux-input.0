Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251550;
	b=Sjf/Dpxf1VL8xyozoTPg6jFWxL91Pizp+bA/+OsFvZSa8DxH4IfRcrOdhHlvoWjOMmMC
	 mgBkAFN6EILdJjEi1jLI+mbi7E8lUJv+wv8dZKojE+5rlavBZvqAVUbyQAmx2I0kzPu+f
	 5gDADevOG91aOwM1Civuu7K0uyQhqBYzKFByOVddcy+gYYuXVqiLJSFisHE4KWDIKyWlb
	 rsCWryyPiRxdpS9oL4VN41jqf+KRZyADbqBaPQBQliYVoGCBwtDqhPLjM8ut0/YDW6IFf
	 4G0bUPjNTZm0AyiKTbpiXMUEVtzmH/XkdO7yye0k4bjfo6Zp0DelvR3kt+Omib3FbpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
	b=klQ3pe3KK/dhdXlHLxpR9VuT2kkdJXSOSGZ9rOb5wWJsMHDmn1rshpV97ORS7z5DGuR/
	 2waTFSJDX8PpX3vies8vqA463AScLjBPTXFRu6Sf46N9DZE7h1WtszzMzJ+kV64brnt5M
	 w+xntg3bkguSdqEM0ZJnz2J6vL3hrxUvUTILuUkU4JZ5tpq48Zo2Ti/4TeHCZeusnpBGC
	 a8o0EPhp9DsYx0GDe/JR5RRtPY3L3p/KYBUmSyr/c9HoLo/hBUSOd5sM3JdlWuBfx3ydj
	 zWMRLkpV1oGldYgjgFW8XAgtDeI6K65lLCeq7UfA4sWajFvsLikadDq3yCbRBU4VqZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/xvfMMr";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E8A606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 02:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/xvfMMr
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3617397c88.1
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251549; x=1798856349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=s/xvfMMru4DjiQEtIU3BLdw/oCEw7lAziacIajmYQasRSGHkU2hP0yOe0Bed8H/2pz
         uBXnPuyosArV+uI8NwKqR9i2nslM7Go2luk94WlR0GLXUXFEuJ8bZfsfurL58M1R1NJL
         +RSR05gSOmqJcmkNLp1iTgypofmB835BVfv4qAeTIvLgH4z6VMYS0zAH4aAsqtBTtpV2
         XRBkNW7SHXIaXZtdtq+zZVltjF/xb65r6aO+uUMKzBQjun7kOGi+1+CKHKe8gfX9u/cj
         YMcem1pdNeZWO6QLqSyPYyaYEw3PASfXRuMa+C58wcug7kwGf+4f1/BI/OtFOFqz3hWv
         oh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251549; x=1798856349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=TU6oQ05v6DbUYgZ7xRdx8JwD4ycHHmwNTkRO7jN6YSsMSonI/T/qi5HpPCjHnLMvD1
         G+cPhmHSMUyjgrCgCVFYYcRAdMJPGPX8eOwtd4/2DQyUuH7hCejFSiomKVQAugZo3sQ7
         4Evvjy21BC4dfmdBxpZv79PsjO5Ku5IhJ0z24bGnc5F7tulkN5bEryBRFx7NhyxAV9jc
         NPK+bl9IMJEWXzwK0zE89TcuZBRbKfuryE1DImkMHtiHSL/EZrLHs2cg4kvtWD2k5WQy
         8EFstBLAsq+Gwsom7/Xuv8XP+8fqD6jZgx00VIZOxw9s/5CGbdrEW/pnMvxEDD/TKn5C
         9HLg==
X-Forwarded-Encrypted: i=1; AL+hErFlde5nXAFDIKH5V3PgjqBoL4p6tYiRmLwKWyDMXMyFVerhMsRa0Qj3LTcTZIANwPAlfUKKF2auqOS3pQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjBNdhHVEi5iQI0KO/Ol+DmmCPdD2l7LEclpvQN+XBTaok5EYS
	em7R20wOdwZgXvm2aVo/NR/FNpZr4+WPYAjzsFchYFrBsAORqC9SO59N
X-Gm-Gg: AZFdTZcPQZsLjOYLolkX0tWhmtouVIDXP+YGJOq1pfN4FMS4zSFYxWoXKqqPjmIxKDa
	YQgz7YHfWfrxSH5iVjJYj7C7D65pIst7r+B3tqdhLGJFfViESOkH6YqNw0Q4vfFDIWtlV46vFS5
	RHJ9KpxgOUr4DUxxuVrTw5CV5VdR14ElupOjKUlx5QjlQRErGarmtFeylf1in3dAxbhByigvnPW
	hSbdq1QjAbbfH0hk5KkowOq4taIWz5CH+2Ow76OLTW+zCleu80LIX3XlgBwoxp5XKPlkYNfzapf
	QbFHrgfQ6WvEjmE5+ug4dGykblI/A8WnygEDNuZIN8LuAt8I8mqPigyxZTdKUhQXzXb9WtoztAw
	8XGw/+qyzauM5lehTy0jyutUMK+/iis/4wMIT9x5NK5KOLkDBNvJv7ZZ8KX2c6ZT8Wd3CCUSmm8
	EcmNz5OD9RI5JPe/pNITNdduSRsiqd03wt2esX2QxfmA4cPOjsvVqZI1R1u8AQBXDJq5zPEgz3Z
	e+06qM0gj+5CCcDdoNlyp0FSUOB3SoVNoM5sQjKHWnoDrbRCpDH6Ucamhr+m7N9VgFDlzpWeNHj
	OIQSosjbplv8acHHYWZCR5zkkjWXNeOpMuSgDkRIjD7CRDr1f3J40kL6brbUjlpKIO8VBLUYVBn
	aeVrHgvuAiwpCEPHA
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12737246c88.5.1798251548765;
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60850689c88.12.2026.12.25.18.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:05 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: hynitron-cst816x: set INPUT_PROP_DIRECT
Message-ID: <ay8kFSlXjxf0Dtnu@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>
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
In-Reply-To: <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:12:56PM +0100, Daniel Golle wrote:
> The sensor sits on the panel, so the coordinates it reports map
> straight onto the display. Without either direct or pointer set,
> event-codes.rst leaves userspace to deduce the device type from the
> emitted event types, where ABS_X, ABS_Y and BTN_TOUCH read as a
> touchpad and a touch becomes relative pointer motion.
> 
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
