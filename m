Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832349;
	b=Ka9JWX4SoVGlANdQ4jzqwZ5n1GcQe7sEVO1C+Sb3QayMjDRbO2A+LRPtBVSB14A8uOhk
	 NbKNBGQFOE9Ng/z0sol9t5mcJIGeHwJjh6Lnk49r/6BZtKxXYZpDZxIJZ3XhUXMJRWVrb
	 +AV5n3IfE+E5nYaPQq+GBJ4c3VjJn9Tre3fa2pf1f1pWuQuQYSThxL8O1BZLM8g9dElAq
	 WigrPePUOLMxpZHBeYbk8/QODNZfveZnMRMYKpYWNEJphbw9BCJhQnyIaj7mUDJ9qN1ZK
	 g3rjHxARrkegP0g3EkUXPfz+vXHKrehyfeBvh6WSaIp/wslkJFGbw36Q7iBhJsIE+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EdoJyxiUWoK0daDetqUnAlsdlCgP17/o536kchCFJNc=;
	b=SiXSoVm4xmBGTcHvgQrYAsxUtQao5R/vGvz7+38kfzaZDIMr9KjDKGp8+6d5tzQAq9sS
	 tPm6LEUo2vB4mb0K++0aaO4pwMZqTpTdDSWJI6OsZ5y/+UyyfqiDlp8OLoBaHsVQXvJIy
	 KeCShjxqvS6mVZmcASgzEAnJWEP5J6N+++Qw/QiC81vbdP4yqgN/Jrbakbxyzf6p0FB/G
	 ImmohCnadqGXb3ZJxQWU47ZlrL2WUlffq7lGtbVK6CJc/+m3LRLp+e9hNKqvgoiKnh6Xq
	 Iz3+uFm2VfgHoc9oamV6nef2SIS6UPFBFXJ7c9tyuPgyeSIBAIoC/g261fkN2Vs3QLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+5GZ3z8;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A177606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 05:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A177606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+5GZ3z8
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so5721716c88.0
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 21:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832348; x=1798437148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EdoJyxiUWoK0daDetqUnAlsdlCgP17/o536kchCFJNc=;
        b=a+5GZ3z8IfW+SrOuBlL1EBWSSPNND23z+NM7RcvLAOSr1MmR6c4EmAyf/xUVaqIKeT
         WAKQWaUwabEhFTVPiTQ8pMa62KCe7QjIcBsNSWNXz1Kwwno/PBHYMe9KfbyjabMShfw1
         J69nMYWRqEp/EFkOVVVAucj3vg6UpisYHCu4n956QD9aRtVNZmyBn6OqgduiSSo3BvDc
         /+5tPKWBPyhCExdUzzSACCi5SuQUF51GPM0CFtG3bxDeyDNcg5+jPWNO+N4Tj5g/jKDD
         dO7GUxizRtFOGr016rZtpFnMKF3GIGr2JpDxQtQeOoT/axoi7pZ6FGOvfu2pUJjJ1rp3
         PldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832348; x=1798437148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EdoJyxiUWoK0daDetqUnAlsdlCgP17/o536kchCFJNc=;
        b=onlDi4ez8wawH2ruD/dFb4f0rwgJqM0NU+t38LobiMXxqsyETCS00LFshFoUP4rH60
         krDiwQfhGSf0VIHzIetZ6LlWSoJ+HLeX+65fg0Y4XnQd8Csqi8LZ0UJsGUWKbDhRo9u3
         nnZ7ob2JpBc2vbwfe9vTkDsYtfsIxaaUhcXtJrOyeXwEBcZCjsTyrarq++lg2hfVNwnR
         posZ+prbygKu+CFTSNB3NO8ct9RScfERL9auRJxZ7hXiahyLGdmOZ1XwbcCxH/ncdWyI
         D6476eiWQuG3bEYehA70n19oxn87/pH/bMJ7+jYKGA2ogiQmz16qEm8oluRUJKemV2AY
         hxhw==
X-Gm-Message-State: AB4q+uEpC1IqkrLqRX8DiF7N6dKTc2OaEr4xHCH3QVuLXsqwhHu2UTTx
	yRUOovpvICbS+GgLo6ckm2R/vE9PxnqwrffWSPzoDfW/ESUGJq1/h2acGYwm0A==
X-Gm-Gg: AZFdTZenCx+Cb1U2YCWScBxibTePFFVNccJ2l7NaY7lSwHxCWhb/s7CBN6sMh6XRz3s
	U+PWue4b//2wPAj5naX1bUpcJERmnUUYcKcS6JwoKRDZRecR9bsSe6rI4p6Ob859dfJYFv/cAPA
	F7ujo34tYNMI6Ex91JgFb7UbdhfJZD8tnGbLuINDxOewM5S/C1Op0UqBYf5PBvNYNmDlUcZwdiz
	8C9hK/ov7oAaiD5ZWZ2oQxGTwCJ+JMNZLEbTaDvki+dpDtBBJgj0v3eg2ttppPkptDHTFO+9xpx
	L6ENFzD2wH8tgFZziDF7qFz5dk+BKSGls50/16XP9eUmImGj8iBQhHKNqRNkuCBRD9W6bhdpcYk
	rpAZ3LJqOTwaZ3fPgqZ2iZau9YMq2TvDvrjI65fjrgntXiWjej50Nu8QLsTjmPXVXcVpXnf6GW/
	jb+IZB8/Sz+2j7Fb1WaTuGKwBcClyk4X4PkVo1Yr6X6ZUtfshPVIGgG4Q9fGKdi3dXQezuTtxHH
	6rfHwFTOe4O6mmp5Zhcs105aAipqx3hjI1HpqdT7sObjo3Pkm5VYIr5LrYWsi06OXBAfIgr/BnJ
	1tIKuit/e7sFPGV0E9xJddHEpZDDk5rJNspezRoTEXXifTeSuk9sxcRqf6j+Ddksez6KTNmMakj
	91yaPPBkx6R/GtiDa
X-Received: by 2002:a05:701a:cc4d:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c14a3750ddmr5277133c88.1.1797832348170;
        Sun, 20 Dec 2026 21:52:28 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20488318c88.12.2026.12.20.21.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:52:27 -0800 (PST)
Date: Sun, 20 Dec 2026 21:52:25 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: maoyixie.tju@gmail.com
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: hideep - check the reported key index
Message-ID: <ayi-Z4l6Vnn8rOCv@google.com>
References: <20261220-hideep-key-index-v1-1-d8ffed26162b@gmail.com>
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
In-Reply-To: <20261220-hideep-key-index-v1-1-d8ffed26162b@gmail.com>

Hi Maoyi,

On Sun, Dec 20, 2026 at 05:07:07PM +0800, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> A key index of 3 or more, from a faulty controller or a corrupted I2C
> read, makes hideep_parse_and_report() read past ts->key_codes[] and take
> the key code from dwz_info. If that value matches a declared key, user
> space sees a key press that did not happen.
> 
> The index is the low nibble of the key byte, and key_codes[] has
> HIDEEP_KEY_MAX (3) entries.
> 
> Skip key events whose index has no configured key code.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under UBSAN. Not tested on hardware.
> 
> Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/input/touchscreen/hideep.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/input/touchscreen/hideep.c b/drivers/input/touchscreen/hideep.c
> index 9384657ece7e..adcd4cb126d1 100644
> --- a/drivers/input/touchscreen/hideep.c
> +++ b/drivers/input/touchscreen/hideep.c
> @@ -741,9 +741,13 @@ static void hideep_parse_and_report(struct hideep_ts *ts)
>  	key_count = min(key_count, HIDEEP_KEY_MAX);

Why not clamp it here to ts->key_num? Or reject?

>  	for (i = 0; i < key_count; i++) {
>  		u8 key_data = keys[i * 2];
> +		u8 key_idx = key_data & HIDEEP_KEY_IDX_MASK;
> +
> +		if (key_idx >= ts->key_num)
> +			continue;
>  
>  		input_report_key(ts->input_dev,
> -				 ts->key_codes[key_data & HIDEEP_KEY_IDX_MASK],
> +				 ts->key_codes[key_idx],
>  				 key_data & HIDEEP_KEY_PRESSED_MASK);
>  	}

Thanks.

-- 
Dmitry
