Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162609;
	b=HG49oBnaYhzvJi9OIvgCe0UbAhX1NcC56Kcl94YYV4ar3fYeOcWQt5K+rvKyZiENtBSO
	 5Bxe+0dn7pmjtCj9NOhuZyac+hCHKj7zmdi+ECuR+DZzkTkAS+q5yfyvab6zyMAcajSli
	 au84cFG3WSZ0gYqouNl0dzWnf595TzikNdmQNY14y8GfVe8Xrw2KwyYSgiRUkh/c9Dj99
	 /BRHTqm2/V8Ap2rUJPNlRpWMX3XwsNFLiyqpJvhXDuQyVKp9HyGjzEzN3Q+vbKH/44aR2
	 Bq/Fc1OT6CD02ysLncc8fa8qbNorR2uJDY2iP9pX2vv+2vgw3Ql1uE+A3D13yuvb0JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
	b=ln3npDV9y1pde6J3pAmrlmdXAvDvxJCSsdbxtoqzQS0BVNgInkLrNUNJVt4DvHjKIehE
	 ZwO0q0hD/xOVAb7mdb+3/8zNqHrbxhaPluJD74N6oYLEXvFc8v3FnPpK+P6AvlS4bF12l
	 ehzCW1VfzIo+o1scqE8E6SqXQVjOEBdACOeeC3OWhWM5WJ/p6sSzXxWcALJs1IPmP1RqX
	 YYrpxzUjARz13bN0r8RnXiYJzbOV4DI+l4Gbvq86+G+IF5cG2quPqmj2jPa/nK5IW1t3R
	 C+x16alggFaUvgEqWiYbdM4GQUBGY+XmniHl5fcaAtGhLeundc5lEcoR2HsVsIg8QJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64B9606A32F
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2DYUX13
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2165291c88.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162608; cv=none;
        d=google.com; s=arc-20260327;
        b=DhM4krFroFYdt6l++42ZWJtY88o+ZgcKlGQHsJZ9XhY3DIB3E84BjB+10boaXbNGhX
         mhdecf+emY0rVNVAmLLrvEiyErggh4Bxl3dkTn8Xp7OkLsqRrUI/weJkWSFv4ZfpMTef
         Pe6Xa1XQ1zlFlmAg3DZ93FGufUwy5DfwD+OwvdOhHvArjqFDOBiiXMl7PbluYnjGmnGy
         585KqB+2AESSJe+Ed0IwbFUwhfbNJFjdlMoLgpQStemFqQ39VYJhB9SP8vK3HTrSnmKm
         kNExhggndQ3ndqOeCrD3sCPQTNh7xbZfivGWtfnbtAmqgo851DD61SAGGF0TPF7tcDCg
         40Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        fh=06gzvl4hlovf4ZyamIb/gGJxA4kNvNasuqmuNKNb9ls=;
        b=rVzurbFi3x9KL5l51vEO9rNXp5NCDtRNUCNy+/gCclVyyoWgFeV73g6rda0bbMQdE8
         JgGlQnPBNT4GKuPxiY+ybBCP2mIidT8Nj38j2IoxxdVN7zjiDCq4vTi2uLWJlUJffKiA
         SPBa0d4Umnc+ng8pqZwRB4wNjoLTRkMHx9p6DwSQJvgr3RauRq307LM9YfmBYeLBjIfx
         fmgFWwzVOmONgFU5JJHZtoZE4e17L9NLPAeRIp4c+t0tLMaZBeS4TLrvWe/MgB5Rn7eQ
         4S8ntCn8Av1H71Yh/xza1aGwBmRJnCxNfQRLn8ptidiUyUdjcmxu7tGfeBYGDZJ/7DzS
         kXlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162608; x=1796767408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=N2DYUX13i5X92nERsjRx/7XDkw7Umbp2Z9wsb42+v41Jcu94uVImbgfMAV3LHmZpSr
         hEsdUXa0GhGX8fo1nRfk2Arrq3/tdt/Lvhs+AYyKcTkZh83lTDOi4L0/yoOuEajD2dHk
         drAnWPG3UbpzfuEsKKPhjCodGK02/OrFlkLpHGExzjxeyWRdc/ictAaoYeD2UA6OU++B
         GrjVWmbii/dMfLT86Wh/UXFJLuT2WZZ6DeRzLWFZuQ7Dkc15ucl7pSh4zr/61VeKu3Uo
         U85ysGbvUWjmqnTQC8W6FCm3xYuNYzY8+J/qMHYx24+Bo0D2LT895/DtWnwHHfu3Vc6e
         y5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162608; x=1796767408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iLJqTZwX27ylKAPHrAPdNRabiA+f7y7a7QTAcIVhzB4=;
        b=nC1vvx785VgBvUAaGkG0XxQ5KsBywsJX0gKmXyhNu5BPzKFIrzZ3kXkDaunD+/HS73
         6uE/Kw19b4GFIa/ZbHddGxk0lTfF2hI7AMnxgqP4IL0gw3qyrfqa1GkbrcTaRuOWUbKg
         b+nQplejLvRliAlqnnzPqzru2WR8UNnT+Rc1Eona7yce0nUuYKykH4jsOQjqCkHauSGr
         /CZQujCjmvtAg6dpH8xQrWrL7nx0AjVApntq5j43kP8WZAuMm+WYtkeRapzD8BC2KK1m
         yFYxksSWSMp/tM4uO8a0PAVhCQKIN0/ak2VkgQmwkSD3xgWgmFrshy7yA4JUnREu09Jk
         1jBQ==
X-Forwarded-Encrypted: i=1; AL+hErFr135FEqylHdzHnmnrJ8UXEejtouRV+Qi3QKjyyEp2rpOOqEuqcwMaVjw5gr7mHItL73SDak84kVCeMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z80ChFVS4nyHXEXL90ooVgsH1jyAmB9GLJ6KYZUkZKhsa5uDMCB
	dNOUL3oVGcGCRTjMpP6Ac1Xx8ETh/IPiHxcIJaL/X61QHWbsQd47ygz+o9LxEdVa9b6rLF1oskF
	yt/RT4Fhgxz+ohJfE7fOfeVPobNb9oIs=
X-Gm-Gg: AZFdTZf2s5d2Vbfpyt1c6pbu4xo4wVK0ksMTOFE/bIieR9Yf+b54YUoZxY41tx274wg
	PlTIBlPvyjCpH1MQQkjjN1CJe3PPvFHWqHtcLVrwjV7ZNHffr+6yXr6Rb0z4S2LTf9tzY9kvSHB
	lzuCQvZPdFNBWnpmat2t6Z1Wb5+sQQC7faVpCAI/opmMPDGQPi+tx4cpGMXzlEKxSBQTz/4lVdp
	j96CCERrbwQMikMfdJkfv9r0XyfsCJLrXmggbkf4m+V2piXaKR9lkq9wVY2mRjnGCeKpHkK6zvf
	bardcmgpJ6cSTxgMSaV+t4qm+pOhsNn2E8wy7YUUTjB4C97AqxGrS+kaMjB6beMX2Mj+0oCLJTh
	rmcSygA3v0HXACAfC6pIJuMwuDiPW3Qt9Ir/kcGLMY+eIBhcdyEltrG4u3g==
X-Received: by 2002:a05:701a:cccb:10b0:179:a1d0:be39 with SMTP id
 a92af1059eb24-1b56b709cfbmr30060755c88.29.1796162607908; Tue, 01 Dec 2026
 14:03:27 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com>
 <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe> <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
In-Reply-To: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 19:03:16 -0300
X-Gm-Features: Aa3M54pcuijPWfGpFeYww9FXCxL090PFaHvT-kE5wO7EpjdMbsraVtjQI09Fm4I
Message-ID: <CAPKD0HeYwJm2g6Ofh-4VnKLqFm15V4v-fjf0QmBs6rn-KaVofg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] HID: lenovo-legion: Add keyboard backlight driver
 for Legion Gen 10
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, David Cemin <dcemin@nvidia.com>, 
	Werner Sembach <wse@tuxedocomputers.com>, Aaron Erhardt <aer@tuxedocomputers.com>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, the v4 link above is wrong. The right one is:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-02acc82bc0b6@gmail.com

Ciro
