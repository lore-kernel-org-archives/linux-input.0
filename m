Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162248;
	b=R9HK5J2hMoAJVCMCBOIL8jmz2FVdRxB8oLevEOrP6Ljg3udMvh8OtiWYZTZWpcZfEN1I
	 18GFfdEZUTwGbnFQXXUy+OQ9BuKPazI4o1q31RPXGDRFBZ+k2M1h9NPZtBahNaVcdsRna
	 vwS567D1qyYg8PPrw4/GV5E2PLBrowqJuSRHSlyiyV2L/e5zeKm+nVTdd+Wc4HEg7iSeO
	 RGrqs0PhZMImbS5qEhE1GVewFTcJOteuXaL/TQHWBi8SVmhf1UzObt/3QYDFYjTmbqAk4
	 XcFm+sJTDVhdLMmm9pIa9RTgIwTPpJQHwin+GuAyFJXxe7eFZlQkZiaCF8MK1LIIOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
	b=JuIy7CE2IzOmqBT6Y+BCW6PsznVeBkuV6uxroH1bDYSDHsxaGSh6dCvx4d/Qezs8bmqX
	 MAboMyb5iHLjzdUGNUHiY26CoL7kTPj0ehM3mVR3vEgLhpA9zYIWf7U3NqO5w4POGWOqQ
	 35cIEFhF74Z6gO/E5CLywByNtnFWTV4edKCyy+4ze1JM9jnI53mT4DGKgVgerfllQySFm
	 bVE71qw7s/Mcq9S08X3rFclgroEo/7Gy4MIYmnjbayVLwJFWJipaXrjTTCcQGyN8tGRUE
	 uXftebQanszxObkq3uFkh6iIUEDtoHRy0cTd2oZbwdTFxZFvdRH+Qjk/b+sK5IjTBkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93171606A32C
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 21:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93171606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii2b6g6z
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1153843c88.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 13:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796162247; cv=none;
        d=google.com; s=arc-20260327;
        b=K83lvgJ8M+86ewIcFcyiutybKQnmdKlgihjPfS3tM98d5i3KL+FdV2Cmu8kY0a2qNg
         ujeuFsLp/PIpx6RZ1+MlJ3TCsOfm9S59c7ZnZaxa6Uc9Y41qK5nkHZmZeOKje2X22nTm
         IORl6s3ZmniKIsccTgSH0ToL32q6y2e3KL657im/QzzHHXFLZ1PP09OwifVfOhNBDsdI
         PhupYmD1L2yz0HnJ2aj9jfTVvMK86xfh3TcltepXalpNt3jpEaaaIapEtBld50/sZ1nk
         o8HgJynXgXMaL169jdmX5L265sVO63D5Ve5RfV7Qnfya7hIXNw1zX7e76ofmnKH4kp0O
         qTng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        fh=TeVr2RR9NHxe4pnOZXQheXd161wskWSd3UusNCDFhsc=;
        b=Fv3Y65MxsP5H4RPt7+2ZYsCs/5kRcGr2vbKKJo5AV6HUZnbbFc3vOHLAIyrIVN4tIH
         GBSgbmToBV//phjf0GGaeiPUy5guhJQZc18wEgbb6hXEUw8cxLJLuANHciyBMl7aLDEV
         O0OwdCppIprBmblHW0in34YxWl1LVvgmNWoenjjsPcNYP068oVEKnKa7Rlc4lOSBjvbx
         w9BKIS8iGI/f8Pbkzt/tGTum5XAfFDtI5mSArBVJRmNddhpxKBykZqR+WIKYPaOaeqXO
         X03yl3nKj1zkZ5wCBCQj9fzhYuUz0McTL5Tkf0rvJ8Oe+F9rUkn/xTxbOVdETNvmlH7Z
         2iVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162247; x=1796767047; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=ii2b6g6zkO9UahmDN23LhZHmuEq60uofLa/W3XkrvrhHYiXxoD02lcZgpQsJn4NfMN
         pLJnNEom0bbwfB3oR9+mfYZjHNQiq43rFvc/3vwYYjpKCjJh6kTkDLdFaDUSJye08JSn
         mf/vJYs1HBttJTfs3AHIqgl4agiArTq6kemX/SEhFMvXK8H0MqfEkH9LNKDCoCMNprCF
         sErPM6E61iKzcGPdksAIarg4xlCBNVElbQ43DRuCuB4NE45gFkWzXoNhxYSYZQ68un5n
         mpSgExuJjaFbB3IvXu9abYGyw3EMyLfL91/VW0yGNzwwboiIbqL9I5LWze6zhooHJ/Wv
         VJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162247; x=1796767047;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bH3+UeYDJZGouePcGQTuCLRZHjJ7jIC0TRUA31jtSWE=;
        b=DJCJZrK2N+c0oNoQf4abAmYPoxFx4lsNFo+UOJeHeF5UREmCZGX4Uce+U9WP2Teo9Q
         YA+zmXPClsdLu0PkoOvjRMJMerdNEeQeygNaH3UBC8XuPJE1/NxsHaLXHP/kFoKf3psU
         4plBYAIhGdqbj6JtteSZvcGLoOfcJyVsF2VDAeWULcKoePudEQiwc1HNAq+Shpq2yKoO
         o/B/wd1wu+8WiVLCDZuLHURzJTYmX6W9ypxtKap+a7DFPb+stjgCmZO08djz/hSj3O+L
         zdGLnTPvWbvdFDPs8gUoDmAV8XJJAFqF1ezCmQNcAmBRZkSIOnKhkj5JqLC9/VYqyuNK
         uk2w==
X-Forwarded-Encrypted: i=1; AL+hErHM7Lr/JjJ5IQnhN3lu3ZGgGMqbiRkLoLtGzflzEBAFPCzXFzXR5vU0dYyK4jRoLeOGTukogBlvGMXezQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2J/ucOmdhL9Ut73q8R4IThxHr3a5cWIlDjIDlTcoEqHPnjxgX
	8G250aCwR+odfYZue12fUVw83A6u1JV3BqGGRzL0CKUyppgKYgDEdPd7sY2+VlevpQGyKMyt4gE
	09Gx4YOGAHPpI0uG9j+ISC5Ff2CQaiqc=
X-Gm-Gg: AZFdTZffDmZghuj/L8oY7TGUJ9tqCgcooJx92cqzfRdpQZmdWY0DvROuVWHLo9VGryo
	pJqWkQmw0WE7uBK6bxW49NF3/p0D4+5nw0hXgEUsavX3t78rF1izY7IX7NzUrp6diRgvv9z0Q/1
	aGfyN3kpKMD85WwQ7LS/9D86ybwovyh4QckBoSUEW4mxMqBJNT9EcBvI6rbRitUC984eJ5pXD8Y
	ls9IMPxrtDZJpeRZA5iLxQA6LZBIZl1SewEc462+bGpb4VlkLQn3QVQnKVpAmuqTsJ3vk3Q0UMZ
	53/yE53rGWAzUwmk6gl6v+ti4jwXcjAV102YLdwq0TnkN3IhHJb4bN/oX3NHEN5RztVfWL+Kf1N
	HzB6XM4PWMjntINCF2rePFstu8ZpHbfn3ySGv
X-Received: by 2002:a05:7022:b044:10b0:181:73fc:e53 with SMTP id
 a92af1059eb24-1b5568e7699mr42009738c88.29.1796162246515; Tue, 01 Dec 2026
 13:57:26 -0800 (PST)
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
 <20261127-legion-lighting-rfc-v3-2-15c55d9f15b7@gmail.com> <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
In-Reply-To: <cf6c5f79994e9b1aaa3aca7aac81b00581e89990.camel@rong.moe>
From: Ciro Pedrini <ciro.pedrini@gmail.com>
Date: Tue, 1 Dec 2026 18:57:13 -0300
X-Gm-Features: Aa3M54rar3UF03rDszFk_CJ_SDGbrhYmj7eoW-wY6pOnpY9WGkeIrOUEMEtnKkk
Message-ID: <CAPKD0HdVnhZ4D5jxHm4S3W_y2UL2fWa4mAiRTN_1tDm5LHYoTw@mail.gmail.com>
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

Hi Rong,

On Sat, 2026-11-28 at 20:01 +0800, Rong Zhang wrote:
> Since you need to serialize SET_REPORT and GET_REPORT anyway, we can use
> a preallocated buffer as v2 did. Sorry for the confusion.

No problem. v4 is back to one buffer, allocated in probe and used under
the mutex:
https://lore.kernel.org/r/20261201-legion-lighting-rfc-v4-1-b08dfda3f295@gmail.com

> > + memset(msg, 0, get_size);
>
> I am not sure why this is required.

It isn't: an answer shorter than get_size is rejected, so every byte
checked after the GET comes from the device. Dropped.

> This is very fragile. Could you serialize legion_brightness_{set,get}()
> and legion_raw_event() with kbd->lock, rather than deferring the
> serialization to legion_raw_command()? Note that in this manner you'll
> need to add a lockdep assertion to the latter.

Done as in your reply to Marco: set and get hold the mutex for the whole
exchange, legion_raw_command() asserts it, and the level is an atomic_t
that raw_event changes with xchg() and notifies only if it differed. Set
swaps in the new level before sending and on error puts the old one back
with cmpxchg(&level, new, old), i.e. the arguments the other way round
from your sketch, so that a hotkey report that came in meanwhile is kept.
Get no longer touches the level, so probe reads it once before
registering the LED. That also covers the race Sashiko reported.

Thanks,
Ciro
