Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796531790;
	b=FRJHxriRovNEZNcNGRE7m1JRxV+Z1Np06cPURwjm57cc2DUbHDR69y3jKwcA36EDuUaO
	 px1rxQJvPzSl7SN0GqEmU2xWIk4sH5zfeIn5yhOFi5ZnDUKy434S0BSsi+zJCIlO0nhyt
	 2buZ1pkjENodqJ43RuwyxFtUK/To3IhHDitOpMdfOZg8wq9X8PP29GNPJ8hxkbG+kwtF/
	 P75jGQ090mggEGTTHWiycC8PYaw/RLOep04s7F6D06BfBGWQztC1U0DYHiKZObr/v3Esa
	 t6KoYubaW7Gmk80XNLlAiWCDkAhK1bhTQBM6sE1BVs+UBSWO/rjiC0HMyb9FFW4LYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796531790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
	b=3cLARywRo3TM2hTKfyBawOBhfW8R/vIiSublgNaReNZiZGuwVLbxPjvLs7hFIFIxawPp
	 cowdjrFvoSoqDZZ4HWHrlBHEsLLmMTwkHkqfe7UcAG7nwkuFuIdn9eJIA3kA+wAzmjTyr
	 1IQMmHyg1K1T1IYFbcE5h4Yj9kqFGw3e/rpR5NKOJhKf2gJEgz08oaJKvEvzp2j4MkSXz
	 QOfaSv4/rCaPRCGGdmYuAmpcfdQzYNudMT+GuM2XAU2wOjalUgLwWAJ3WG7mJ0i2BQ6yX
	 iZ/gji1xAiHDIevHDWvP/P3O2V0VD3p70lQwzy9YX15fHOmnl0G36hkMBGmALXQDswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGmzfyHn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4B0606A321
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 04:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGmzfyHn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c336eab8so4035737eec.0
        for <linux-input@vger.kernel.org>; Sat, 05 Dec 2026 20:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796531790; x=1797136590; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
        b=kGmzfyHn1mj3W9hTHI+WCpvPh00XkmKoD1JYVCPx48j3BG3xgCTEiIsIIUfuEuulQ0
         SQoAuwjCC7D0WtVzf4LNOOiMZlVy9oDG6acuRCfAnhCKXMYn6TA6pPqpX4C0+Dar1PxR
         zuR3nxvGxWf3MbytJS8ttpU/AzIY9gl2qlQF8CNN9GUXXmlld4ti1Kap3sURIadSHdHx
         puIAFc0izGYVU1P9KPOzJj2+B+VUzfN67Yee3L6seBTY54V2fRPxkAtzFxZlw5kOr055
         mT4RDmfMO21sQ3obQ1RSvhbllwCgGCBNR5/IHwmYQiWkAvVu776OeAcnf0X6Hq/0p3IS
         xpYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796531790; x=1797136590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7njp0Ily1vD7Q11ry1BWIs60f5pThO/QcclXZNNATsw=;
        b=wO9G0KdF7csnuuJ87dc5mQGnBL46/abP9eMLzXrKqTCl1Pb+bVuFmujFxX1vQqbLcn
         UDJCohmIrM5za8QHPeWjy64yQW76UsUEPyo93rjdy2swRXS0rcMUdxR8RX+aNlu0l0QP
         ti/d/dtUq7lH8O/CRykvVK13PHS6SPk4z0z0wrdbQtcTBPaDA+WHw4nJupTv4U6+izhy
         loE9A13uEeQZVf4kJ/QYVtUFAoJxq9oIgPGIgceCrXLhfeGNmYRiePXciLxPCiHf/INu
         doslglHivs0Fa8w6tg4dyGo6RI4fwe/JWYiVXsafN3RQJ3lxKX1+NcwWiX1swWH5idsH
         O/gg==
X-Gm-Message-State: AB4q+uGMrGV1MC5hgDstYNFKyQfpdawz9ZPFfgk/O+9wduFPgrbiTAF1
	MO2OXdYhLol5FE4t9Kf557kNmap5HF1+3XkQvMUiOAZ3D8tRgvuk1LeSPkCbLw==
X-Gm-Gg: AZFdTZcpD1o3EYlyHsVjlSrIhITbrpbMzOa0H6jud+VEpzBAtQJUs834l4fB13TDyPM
	tJsfmidfqcFrjkEuXbia0dbpammYk1+2toI/QmWIGbCDuP+fX+rRu5rE41n+WnAyUQxLRhdu2iQ
	M4sqM0FHGCPdFREFipWEsf/nGUklNmicHlDrAzkjhRiQWmR7yAQCfFSiIjBKZKSGdZyrTJvzcvp
	SNOO/Bp6/NMS/SXKg7Q6zcnQLqv4trsVn0u+69HbwAacM2UCyKe6btbquas4EX7aN1xky3rAbhh
	dHq5H7HErPmwRpuA4Bxa7GCtphZHN/QEJXb8iJ68myvxCahfr8Fx6ATt6bajIYbMFMmVPWsJ7J9
	7d1LtsvsAjTaO2WaSZkX8WjzScFFW9NF2i8eitAAm9ezztNxU0t7WYl2ukoIJh+Deu3L8vK3sb7
	v0SAmMiVgaappr3EpPNxK0YmKpgiBNfv/mdo92geiTQBwfwdvaayVGYF1Ca0ke/2JP82FDzRzix
	OHBa7aUOUrqDpL2SCKgoAo14ruaHuLclpVJ8bMfIj3vSGCyFvcXwUamH+cj9TOAfJfvLeOgvLWA
	ZY015NcXCZhZXAhCFSxsyw3+KIX9sknRsWVWYmhoi5xSjYN+3wDMYn9WWRp2xTT6RCj9aA==
X-Received: by 2002:a05:693c:8096:b0:386:a10b:f709 with SMTP id 5a478bee46e88-38742db7b14mr10125239eec.21.1796531789522;
        Sat, 05 Dec 2026 20:36:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm26477093eec.5.2026.12.05.20.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:36:28 -0800 (PST)
Date: Sat, 5 Dec 2026 20:36:26 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>, Rob Herring <robh@kernel.org>
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] Input: rotary_encoder - default steps to 24 to avoid
 divide by zero
Message-ID: <axTj7m91WwwDSFFr@google.com>
References: <20261205112855.18-1-shxzhaosr@163.com>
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
In-Reply-To: <20261205112855.18-1-shxzhaosr@163.com>

Hi Shirong,

On Sat, Dec 05, 2026 at 07:28:55PM +0800, Shirong Zhao wrote:
> The driver reads the device-tree property "rotary-encoder,steps" but
> ignores the return value and applies no default.  If the property is
> absent (or explicitly 0), steps stays 0 after the kzalloc'd structure is
> filled, and the IRQ handler does
> 
> 	if (encoder->rollover)
> 		pos %= encoder->steps;
> 
> i.e. a modulo by zero when "rotary-encoder,rollover" is set.  The binding
> documented a default of 24; honour it and also treat a failing read as
> using the default.

I can see using the default if the schema says its an optional property,
but if somebody trues to specify 0 why not reject it?

> 
> Fixes: 80c99bcd2861 ("Input: rotary-encoder - add DT bindings")
> Cc: stable@vger.kernel.org

In any case, I do not see the reason for this to be in stable. DT data
it is not an untrusted input.

I really am not sure how much we want to validate in kernel vs relying
on schema validation. Rob, anything from your side?

Thanks.

-- 
Dmitry
