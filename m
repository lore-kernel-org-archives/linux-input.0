Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525610;
	b=FRaZxFOMwn6dM+UK7Ls5DRqZSSFJhXNnjuWqKvyDnzwFncYyUWRpZKgYq2wn8wvcEx2K
	 e/AAMBssbEus5/Cr0ddlKKO6nEdPonzMJ9HJzdtX4CYkOLNop9ELiGBTnqgElQPk5lFvH
	 uTc/OTmQRd881IwnDaJmlIZVsR3OP+WnZWArw5z0TaAovDUPIS41N0aTX1/movVYjsdtg
	 Se84pInCj9Ps6Dl8iuXoy8cwyXySJDwbO/D1TaOPU0hJ5TH42gPLQqIAhRm7UKwCuC/8t
	 ER5goPocwqUWddNXHpcje6fsPuyBExRH+gL+0ztM8/eqZZ+ZKhzIY2lYymboZHXPAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
	b=4Fcv43Hy0itqpgTVu7DRdmpvknr0nwh+z8q2+QQdSnJ0QkCCt90Npe4tId1+LMttSgAo
	 DiRuvgEv2yb2wHtsD+gF1xswYKKFDmmBA/ApE9QikjkU/dnfFYfm0LxckxHelldogD0Gg
	 ULqD1NGGeD1upQFIJhZ77tHh6U7OzhRDdFyDcBANHUnY1/qEYb8s6NTnA/Epc1zMPU9u6
	 TcIcsPdiXYYCByU+hlejy6+F73HX5zJNcZpbnxE9JVa+caI3ENZp1O5Uj/mA53juoKnjS
	 VB2ERruG8EwYuApfJ7AztHNgHPs1yUIZXpoANFEtaFdDuIBwgLmyfekGCO1UQr+tu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ge7bP4Ws;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED14E606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 06:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED14E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ge7bP4Ws
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7280412eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 22:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525609; x=1799130409; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
        b=Ge7bP4Ws2h/asCQBC2TVznymkbFz49Sy9rN1QFXWYBhrwkaRRyKbG379c1LGvHL1mv
         K7LmFNfObcQsnNG67lwjBRVbBv0D/EBKfqNwfTJ4684jy7yOCB90uzWpwHpGYCCNUVj7
         gzkLtmSTNaFwNkC+FWrvliSOsW8wkt6siLaJO1VHPO7dTytGhgSevemRNZqOpT3UPwYI
         PDfwl6WT6fMXSDK1SwSICUi01FUysEA2+jVRPmiFOWxcKf6GuoGAwcP5RVAoBHYYvpqi
         usbNRIX19WtadUoN108eP59Wy70c2Umxxnh62/YvhTAFWta3MBuGt649GLbpZ/wufslF
         3BkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525609; x=1799130409;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B99f6VCO2pvqMJl5BrsNtRp6fDvF+hyDqhOoTpgx3ik=;
        b=yYNmZcst3VTiFrhfAZIk0O/nGfpS1Ysm3SHDooy/IG9YeOOpWxZPjJ5gaAZEnYaDJG
         7qQUDGqgHESMkSfqrDpZHVOpd5LDkmSrliZ/Y+ysPrs0bKYfXGqKcLo/WScRvEeXZ2qx
         jKTfExlF3p4Nnd8UZXh+e28G4bGjdLGhY2+4bYnYjdx4+5/Puu5Kq+P6Se/YwyilHJYW
         pb76oZC552pQPGl+A/pkrjXZU/P14YrZS1nDfSJ66XxoiIz01KPdX0675a79Ae/RaGSG
         3Q3Dd02nvHiKo/6EtZNp4w06ndcFJr6uQ9miOV3w0x0NnWxEoo+PCaQEfRCI80Mxw2kh
         gRpg==
X-Gm-Message-State: AB4q+uHmKhZ1G3E/Y/bgSqxQ1sP9O5J5mVWdqFHyBfKWXZ9IimEUwi42
	he5teYBStofnWCt9TDZaHa6N75X7KWyLJU+oWmPlOaL7GXhs4nJDclkR
X-Gm-Gg: AZFdTZecPCNeVFl2RYzE3PCYAydtMYdwh5qD1+OW/kCRiyvPKm0DQajo0p8icWsLftL
	wojVO+hiMZ5FVHXfsAw+QDAcOzRNj1iryqjrkF6jxsXQrZWMTkqVQw1S0YF3aw02U9NaD/JNHpA
	2uTt9QxeLQPLEwsUT/8wdrkGIq3OLtMJDMeQ+1yfnghLcEc2Qk/NZTrxCqCKR7DNcVU7SxQ1Nq+
	+oVxsfLhhOlQGqhkgPg5ZL2DiyrWyya7i/cBAgqCGrLaArCAQ7HaiXCuP57VYkwVD2UAKxADcqQ
	fqvmoWBangc/ZB5EHMQoMFBG9sXYgCSnZvbxhiEf+hZs7CqkSOmKxmf9svW1LHkypAerX/Ji312
	/Gp/QOXqjlV2Kud32zJpTvbAGcpsvM7/23xLknh28l+j2lS+C+rRd8AVLCpliX9vgW4GgQxqZNP
	IboIwRoGO0E2nwVnHtdn5yY88mWtlKhw9tye4riLAyRdKSanMxoMXZvh7YFZKMRNJ30LMGVvUQ2
	8YBAxdL3rAM+Kez9w/Pq2AlmTPBd4BVTG9HLiTGUC+Ep3pMfUz+3bkjHDGjLvxk0RPgNjDeiD0+
	88KlaclaerNqkjkHjTTXAQ5Sykyy283nQLQ3XcCIUxlykyAK2+zXIvu6JUz5zwRXzgxyuWisQLH
	BA7Ty3d9rXUsVDVsY
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr31533342eec.23.1798525608943;
        Mon, 28 Dec 2026 22:26:48 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm32486561eec.10.2026.12.28.22.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:26:48 -0800 (PST)
Date: Mon, 28 Dec 2026 22:26:46 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] input: hideep: Roll back regulators on power on failure
Message-ID: <azNSj8O2mlbWY_xc@google.com>
References: <1795076094831-4-142a2b55@mail.zgclab.edu.cn>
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
In-Reply-To: <1795076094831-4-142a2b55@mail.zgclab.edu.cn>

On Thu, Nov 19, 2026 at 04:14:54PM +0800, Wang Haoran wrote:
> hideep_power_on() enables the vdd and vid regulators but does not roll
> them back when a later step fails. When the reset command write fails, the
> probe returns before the devm action is registered, so both rails stay
> enabled; a subsequent probe retry then enables them again, and the leaked
> enables make _regulator_put() warn. The enable failures themselves are also
> only logged and neither propagated nor rolled back.
> 
> Disable the already enabled rail(s) on failure, return the enable errors
> right away, and disable both rails when the reset write fails.
> 
> Signed-off-by: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>
> Fixes: 842ff286166e ("Input: add support for HiDeep touchscreen")

Applied with minor edits, thank you.

-- 
Dmitry
