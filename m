Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858191;
	b=h1Ti6tL88+dcD91xBiaX3OGKXFk4Fi1q/NBUssF6ZLeASVHmJGaEh946LPRwnWraz1cj
	 stghzc2qLj3lawvl6mG3b3OJMAGrLQ9Zx1o8xXbnUKdIMfS8SjgcTUDEVyogqgU39OjCe
	 NADNf1OV7dtVsjkl8eEEKa4f4n/guYhnmCf5q2VOkd+ppt3u/3j9Q0bb1SZs7YNZshsc1
	 +4pSkqcIPLijfIS1/aNx9srq/d7NtjS5vppPxSML0zBzcG3Tqe6YpZ/ik5sh3yOlRbzCZ
	 GdxKOzDdpLFMrLDK9dP4o07Kz/GYaiQ4pgIQRoE/o9o6ZhTy4UzDpkZIyazSCGoeyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
	b=kI1yOSMbxxhOSXSpxuCjfyOvpDmcBGlBWoKZpT5iPXsqVAEpipL4oL3qb+6B+oChtemv
	 PK0weUBg1hLA9imZy0F8w8J5mWQzBupAwcSUu+crlsSmCsPuLUmuiw3X1F11oRwLBXD4V
	 qaCtCs/5wb4CSDFlo9xJuIsHxwuRzPL3qYf5P0GvCAKDqYTg/hkp4jbnJ0UORaL8drta9
	 dtA2CnUUiM63UKSfPqQHtDw5p1YLfiVOecpfM+1LBUSb+kCxu6KwDq42+hfwcBRBvCnBu
	 J5leF3VO2Al2NxYkgs4rqpMbfeI0hq84QKti8DWFbtvYTXGNW9nzhunMYI669CLsAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pzbEG6Uc;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49CE3606A31A
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 23:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49CE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pzbEG6Uc
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so2577103eec.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 15:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796858190; x=1797462990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
        b=pzbEG6UcXv4AVEJE0OSC8bRgULhuWsqbqKTrNQCnGIXE7wiLYzNa5+9muJC6tgRv/Q
         S8HYbYlgk7RyaDK1FURie5r8FQrOPINqcvytdrYRE3w0YQQADXpWtEysi4mGwxxB2k9G
         lmOizOFIsxTbKCdm/sz0tk6amfYJMwwZzPuawrIKF6P5xWXH8u73W8JNrGPQdmPib1nt
         SShxYAf+CLu0urUWkKVjMduL027WeIvEG8wLcMB6/T+DqTUHfdDnw9kUGxaXdlJhP7BT
         kUq5bKz/yuo4HoncdNf+pmJXRcOFEfd5EzHIP96R+G8kCT8mBzOh6b0BgefuWOpos8Gf
         Makg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858190; x=1797462990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LB48goObxcPO5SDz3ucVcvtfu/Roixg+Fk1TjCDWwao=;
        b=ysGsRkgVIQCmRnNkdL+6rd2uvWv42FmzhZZeig5xeigJnR9zBEKlnnALyS1mITI6+l
         AGnBww5JmkgpTLM+j7N1fBqXWev9DM5B77GKyZ5aAl/rvH/ZMnYIrW2vK3o3nhl6Octd
         zzp3+HbX46iHcNsc6zVih40RABcEMA1uHnvpVPJN9Dgo8132elpC7EOOvtbDs6bYqGP8
         236Ae4X9/dZznhYPg7W9ly3mmLIn0o/7usUKf77gEzg5DU5tPhiNy5r9byj/9YKFEIuC
         BZHh4pmLdRDn4RkkRYzHVCtUkSEFiOjMz39FpbAq9ger6g8PSn89daPDpBY89mFGAJNZ
         79CQ==
X-Gm-Message-State: AB4q+uHyB4R1Xn19p8m+ZRcjW55V4rZz0EH9ST1zNdcHUiyyDHLGuKyy
	Cr8TrnnwtOZS6H7IgksfXUXE0YljiepibLOfFtRtRjQqqGoO0d9XnVDuHXpYx4QAiDU=
X-Gm-Gg: AZFdTZejSOl+TGf/QKCBnyjNvpUc5qXtbHjkMB1wizgN2rcdy+Dmh+ZYKGNKE9fmlks
	R/UE4/kn9MI00rDJBsBC3g36fbuylYild52BqdsC7/0cvylqwg8tCzLepV29iZMUKtQixFCRANa
	30xtYKGuYW1p9fufi17H5gy7OW1Dd0y/pcQRH6kWKszSMU7lef7ZECwd//XAOGfNr5J6i1vcC7S
	HSPwTa7kU4F6xRtRu6ez3FhWcHxiwSsIniECkbNFyTwulyjb0f4kKb2VqCTHPYo0szPuea0gVFo
	w03i67fy7MWKVptd56u7hunVYnzh+/CLAAJ6rAKOc7CFJRUvO6OtKGfGSbNwFODw+0IjaMATmav
	nYXiine4N5IoqskWe6L1X8iB2kQVU6vMCW13lZsm/DEC+JGPLAoGvgoibc9NTKvDCz+MXIJKvpI
	a4AV39MKV926rZiE/RgOFY3VYHciG7169OWd3+mJOPNPjCentuq3NxuUuoHjW39/tcHoxIt1YQt
	roD5LNCQImwB2+qBYABlc9dQiKOe/dKjCNn6L8YnQ0CMQ5ze29HCdwFO50xpf1lWN7QvQkD7IBV
	Gp+/zHQtFTArgNYvNGx0G61k3iER3q4dWJjFiNcS8LS2cR21MI6jk7YH2n9nqCdVBPca0ozTuX0
	Db8y9qfWZ5lFZ70qlc2sN8n5CY1KY9ElAtwj2RZFjqIjf2wQ=
X-Received: by 2002:a05:7300:d20f:b0:387:217d:98d with SMTP id 5a478bee46e88-389bc39e93fmr3479347eec.32.1796858190374;
        Wed, 09 Dec 2026 15:16:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm11114978eec.24.2026.12.09.15.16.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:16:29 -0800 (PST)
Message-ID: <e7ab3b2d-0091-46f4-8d31-6540d079dd8a@kernel.dk>
Date: Wed, 9 Dec 2026 16:16:29 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] HID: hidraw: convert read to read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-2-6e2d6e83abfb@kernel.dk>
 <sashiko-outbox-259396@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-259396@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:55 AM, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can iov_iter_single_seg_count() split an ITER_BVEC read across physical
> page boundaries and truncate the HID report?

Yep same as the uhid one, same fix for this one.

> [Severity: Medium]
> Can a zero-length read discard queued HID reports and loop until the
> buffer is empty?

Sure, but it does that on the current kernel as well. I can add a prep
patch for v3 that returns 0 for an empty read.

> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally break RWF_NOWAIT write
> semantics for io_uring?

Yes, that's what the other posted io_uring patch is for:

https://lore.kernel.org/r/20261207-nowait-io_uring-v1-1-b5c04815fcf0@kernel.dk

and not really anything related to his particular conversion.

-- 
Jens Axboe
