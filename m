Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744157;
	b=5Kps7xavnGDodWrAGCcSjLUja81SS1SNnAjmjhjxPVEyNggQs5MwsNrdDK56HZqZ8Y2w
	 UVxa4fINmDG7wrmky3Eb2cE98dUsGL1z3aJdDLzKIz4dD14o7Ebcx7QijayYIqiHpNUia
	 E9R6dNenpNsLQJtqWl3JQfNMEHk8p4fHILx8Bi6ztiawkDVLup8i32/cKNY5Y+CK4KYTC
	 G0c7y+G0zogOkUQfWOE82p3I0vaYRnwDBRMw28zq+a2dii/O8NKPC1Fu1s6S8J+gTe1ZJ
	 bcHuUU5r0894e7NcvVhphUcacADPrHzicqA4XmwzZBZ5WIFBIw53QQQiZj6yDy12Gjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
	b=tlYgNHXctrmZwGvgevqjaRSDbXztfLl7p2pOIPwvdf2pZOnIq8kmN54wizaR15cJ+gND
	 N5APvAI9netn5apbuRnJBO9SDBtLE6Vq1cS+EOXnzGWIgnhMprMwwwqyWBzDIqi5D9EI8
	 /7CHz0s7tzSd9jY/CMtuvO1W2MbFMg7tOUr4O0EAJ3RjciD7yDxZwllh6L7iNLJDJjtG3
	 zc0wXglm5K7ru1YlGE5Ids6Z5G7zJaS/e5ryibb3EqedfX7XX7dg7i/L4ElPl1K2En7Q6
	 fkPK4nFf918k5aT7HQ6IyTPSXesW/eJ3zr4CciDWf2kSSAi1SI8vr+t0RKrKSj6ha5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynVNVz+s;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEAE606A325
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 05:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AEAE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynVNVz+s
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2808241c88.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797744156; x=1798348956; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
        b=ynVNVz+sZ6Q6sUJ1exOyQlwQOaESjN+4j0wVAAwnXRoD4TONBGRoMI83uWo2lhO/df
         9UV6uTnKWXaMUlQEfsJAQSl+2XdrGz8feYenPcwcSrMthJeoeismF961RSdtvu49ldxs
         MqdNfg3Y1dEq9rpzLPvyM8IvsDjsrcIPnwMAbJuYEfrupujCnKmAopPbwqIPCeexofd1
         qNegh67vyAwyGaWn+wjCHC67ozOVX/oanv1tA4PmRICNNPxbbM4m6X8qPQeW4MjKThf4
         AkJSsKAvAxPtocJpO7zOkh/QCt6Y5qQyn6Bmtm4LR6cMRfdUMiNiiIqx5zjeJZUithwI
         vYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797744156; x=1798348956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gjPBRe8wCrZHttPAlqc+UDLl6iaW44CkXDITPQCZPQ=;
        b=EVYtR9ijEGRQdi2Rq8ShhZ1I+35EnO+lKaqrqAJHToqB4H21xTGdD0OVJpoLGCTc/0
         L1AGmt5Q+4Ztxq5hW90fyv9QcCKYF0vqJ9ckr4W9aDX6Ip/8r78mpx5U+m3FkhpR7dcj
         3IdWyoyVqXnWnOk0uB0BYf5+OXuOPMwmNi5S9ChBLcKC9qQM0GnJKzk+9Xf6PJqgdriG
         ZxSMq5jI9EweE9iQhEcLYrHMD6dSmuJQgpaJbDe06CTdb0nSg1REVk33yeRpcrxfYg4h
         Gc1fByCg5+hygG6l59Y4mLt+ZHGY0YTrFRtmSYJfkNS3C9vQez01cXi0A1q8CrBLCJPE
         3/PA==
X-Forwarded-Encrypted: i=1; AL+hErF4xXUzAU1ogrsezAD9u2CfsXl6AVskfFCg44KudsbD2HWoQmCNyVt6sYZ+Q93a48wsdXHCXbDVSTpNmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFt9pFKjVYAFZmnCsgkVOW2sI12VSBZQFLNTqiPvg0nStnoiwkf
	PuI67y7z/eFTo+vtf9hhY6Mez4NP2+J0HQkiL2j/xrn5BwDcw5Y/RbZY
X-Gm-Gg: AZFdTZdIEWWdIBkEnoCcPE0XjLnGW5+wrM2c3ikyrTwE6BQsP099zdv/tFkb2CUi2DS
	3TnwUx0VkBLVNcOAXBMAldhoKvsjQFbQrdGVuOWcdQxC3EzcukujskjOtckhJDvguZqbXPYQKnQ
	98l5sBKfPkwg/QJZqaHv2MB1CVeMUkALJ2dAEN4RUf/f18gMRImRwhsiq0awluWWKjk4UugYl5t
	NO60Pf3EE0CdydhzFBPPDau6aK2kat7U3ZB6sNwR9vYtVmyuCzz8i9OkXYmQAjglv6/mx9tAdac
	8kyNrODmHwmZG2tQVkW/4CXysT7KTBML/pIhbPdF7wtSDrBKLMqMhU01icwmYGBpzRGlXiMUrga
	OQodTeXg9YBoWc5JoYIqQvVTIDFf9CvMsD+teYYF6k57xMDZKOPvmQTnky5w+SZn2cyoAiepsrv
	9GPYcezV7JcW5rEXjJsA+056Xlsajs7q2U1xtHU8eepX9sAk5N/moVty49QnYixE2udptIT/P8T
	a/YnrkiLq2UWNJWIEd+4h3nl6wlk77q1Wgy39EMTsEH4GA63iXQGP9m6JALu6HC8GJXs8WlbMxM
	j3jrvSX0lSoVJxGZpHjdtHMYCjn505RZv0TyOUi453Ie7GmZPhmhP2lfML4mwqQS04LwALfDoZ8
	HMP+3JuhSMwNhfxeb6Q==
X-Received: by 2002:a05:7022:b141:20b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c1c351b8dbmr3445468c88.22.1797744155649;
        Sat, 19 Dec 2026 21:22:35 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm11776515c88.15.2026.12.19.21.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:22:35 -0800 (PST)
Date: Sat, 19 Dec 2026 21:22:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Li Ruijian <li.richking@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Ian Rogers <irogers@google.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fixp-arith: Keep the 16-bit negative peak in range
Message-ID: <aydmABAwObztrEK-@google.com>
References: <20261217034640.4138679-1-li.richking@gmail.com>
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
In-Reply-To: <20261217034640.4138679-1-li.richking@gmail.com>

On Thu, Dec 17, 2026 at 11:46:40AM +0800, Li Ruijian wrote:
> fixp_sin32() returns values in [-0x7fffffff, 0x7fffffff], where every
> non-zero entry in sin_table[] has non-zero low 16 bits. Using an
> arithmetic right shift by 16 rounds negative values toward negative
> infinity, biasing all non-zero negative angles by -1 and pushing
> fixp_sin16(-90) and fixp_cos16(180) to -32768, outside the documented
> [-0x7fff, 0x7fff] range.
> 
> Beyond breaking the documented symmetry, returning -32768 causes 16-bit
> signed overflow in callers that negate or scale full-scale forces, such
> as ff-memless and hidpp_ff_upload_effect() in hid-logitech-hidpp (where
> (-32768 * -32768) >> 15 produces 0x8000 and wraps to -32768 in s16).
> 
> Use signed division by 0x10000 instead of a right shift so truncation
> toward zero keeps fixp_sin16() and fixp_cos16() symmetric within
> [-0x7fff, 0x7fff] without pulling in <linux/minmax.h>.
> 
> Claude and Codex helped prepare the v2 update, verify the angle table
> outputs, and draft this description.
> 
> Fixes: 559addc25b00 ("[media] fixp-arith: replace sin/cos table by a better precision one")
> Link: https://lore.kernel.org/all/20261119170443.1513294-1-irogers@google.com/
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

Applied, thank you.

-- 
Dmitry
