Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524942;
	b=Hi5e4SKCctu2rkVovTP9gbfk3lxpGs6CNFBA/gPGmVNdNMsEeRDdqg1DI7RQwyUOXTWD
	 hpJOx6fJv//F7QUvCH3KyDZD4UQ2G2iM356gHDcfmM5osfiizx17RlTNrWQiy6Wkm2gLb
	 4i0LP42wuwOSABj6P0DaihBK9VF170P2dzhOzkZv690+qiuDBDXrerH5gE+EO8FybhvTh
	 USi0zqxStQ1sZkLHX0tp48udMULNzDhXnddGImzbpenhdP9Qj/t3MbVad0FN+CD9OMCfR
	 PE8HOcbIrv9em0n5/DzzqnUgGXN9NXnmR1WF4O17nPWKq8q1UH3eLspyEccVO9EoOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=/xZ684tqbT8lQV/fQbFhkITZjE+p9H3JrhRyqKURlmE=;
	b=NnZtJkwi1Psx60ftI0AQEOI052wIrUBo84UgCvli9ZJJoIEpGFidy6trDqil1bF3nnqt
	 veKcaDt8WhSizAPBn5WTg3OXsV8O9b/hK+gEkYqhPVuf1zHPpQwbLhUL2/detc1l5YPWc
	 NFZMrlsKP4uqv82Lu5HbBKVRNwlNhFzHb/8z9rBDPsEiTU4h73KmJrph2gLCcy4qElnHs
	 IKhZgh7K9QlHwLOrNBFFBqXRybkZFE9nVoquY59kxj5riBO13IK6yj+3m/FcVf0zNTq3i
	 RjGnab5NFJw2oTLpl5OkwQzDFpo6AlEJ6jt7Ptq448+pmu48Iam90pYrFfMA+ImBO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y01iz79z;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C88606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 06:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C88606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y01iz79z
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7273638eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524941; x=1799129741; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xZ684tqbT8lQV/fQbFhkITZjE+p9H3JrhRyqKURlmE=;
        b=y01iz79zbEePf5ObZ3HBqNFqHZbh6J2T1Cxkuh8CQc17pLcECRCv8YKAYpD77NZRjx
         OhZ16l83Bts7dBh6Z7CyrzvCe+wWDhgmRwN5fhQpxgftOoLff7qW3Z3B9TH2gwqrTpkz
         XHAdZ1iW402HFOTcFRtakN8+Mg39Pm/ARx9XcH4DVyXmHfHeli6BjyratujPIxhZpTmw
         buxxNATQhIEXR5EfwXd5VY9AmpBileegJ7TYrjIysrWtrSs2JCISQYGkJgY9TZJUvHJc
         IchE3LzAXizIuxVwZU0JgEYAdDyZ9hzjlGRpTCslG5yS9CrguokXqBiCMyMiM4QNySd1
         +sVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524941; x=1799129741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xZ684tqbT8lQV/fQbFhkITZjE+p9H3JrhRyqKURlmE=;
        b=1ImpGKzXenInSMvLVsDtaB4i5HyXqmXgeJxvomQ8rVUiIVYvltL8NZY+B1YT4uRScU
         sZKWbbGmWwwVdijaqXcv19PqrVdgNqpAngF9om8/KABvrJdXpfn6R/X5VLh7IyWHDxhX
         62z/pi1wHLQq1EXVB5a+Mud/6MQIr1WoixFLrhcekbRqolmRVWxSJkL1EbN/TAvgNGBm
         JFvT1pECl8AX4OtBHerX7xRaAvy9jScnOcX3ok25wO+qY46FfNjQV+gdkfgeHUBl1TYc
         6ko0/Q9x5cBekUkCZPwbknvu2gDkkKnQRnaf6PDYNvOjcMeo2rR/iRqWM5mkJZHjO59z
         YQSQ==
X-Gm-Message-State: AB4q+uHKNajo1QzlyLFxCkZVtlXWzbK8oOfvtF1bSKHYDruWmChXy8j7
	jYsp48ki1j7r0X3kUyh7MCRu5fdk6XhTJH7jtwuG04yO9bm5uT7MCCjo
X-Gm-Gg: AZFdTZfywPquqhl0nSD5LfGYuAaTjd2VzevCIOZFu2wqVE54paSxfkDg9rh6bWlX2E6
	b5d84uedE91wBDQ1J03V5FEaV8Bm/FJMiHii01QEzi4+Zi+IznOCrW4G2V44MTdDxddmN9ps1h+
	qRRzn1LkVvlroYMp0XlsLk+ILh22c8N5qKxM/Wx2EE2TtR4I4fvuitCH9n7rlp8YKtit/TBZLwp
	4cCTPqeQZofrDuerNUlaVpuoci+9CZad7UmpwGrhxRzWRhHiLpLSAWxkZSMMmGID5hC/9eMCT/C
	0bdVQHUjVAruOtf4T3b6C+h+/XvMeH2P/hRtJNhEqSmdyZdO+DWg3wSRwF5anRImtScOITdPQOl
	A4Hbg47eMShfIZqfloB5UkYB+9Q1dy0tBCbR5eYW6YNune4WWTP9C5a68w5pAnaIG45B8o86/30
	nL6Ez8a2A6Jq+mLsi9P/av4kCiXkJyv831WE/qcV7El8/O7seXlA3D5uNyJlBn+VIedMnU434kg
	BAMA419itqGj/HYhYXeMGPg5/iNbndOWG8KgIHH2nhCS8EEYxyEmP6z/Qcx8yKrr5RoK5rSeGVR
	O7Gqul2QbR9oUbbRIj1F48wNFtuR6F1CuJgCnh6pNv61UpN+AwvFRakownhBAKsJxBjHrc1Mtj4
	ANHjDOIU/PcZZsB+f
X-Received: by 2002:a05:7301:6494:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38b277e5e7cmr20551094eec.12.1798524941246;
        Mon, 28 Dec 2026 22:15:41 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm47538580eec.22.2026.12.28.22.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:15:40 -0800 (PST)
Date: Mon, 28 Dec 2026 22:15:38 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: hideep - check the reported key index
Message-ID: <azNP6v9_u2PfT2C4@google.com>
References: <20261220-hideep-key-index-v1-1-d8ffed26162b@gmail.com>
 <ayi-Z4l6Vnn8rOCv@google.com>
 <CAHPEe=G58Of4V516CwYiXFwZ0A-4fXKQogpSMy0B9aJi6UO_5g@mail.gmail.com>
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
In-Reply-To: <CAHPEe=G58Of4V516CwYiXFwZ0A-4fXKQogpSMy0B9aJi6UO_5g@mail.gmail.com>

On Mon, Dec 21, 2026 at 03:21:12PM +0800, Maoyi Xie wrote:
> Hi Dmitry,
> 
> On Mon, 21 Dec 2026, Dmitry Torokhov wrote:
> > >       key_count = min(key_count, HIDEEP_KEY_MAX);
> >
> > Why not clamp it here to ts->key_num? Or reject?
> 
> key_count does not bound the index. The index comes from each key
> event (keys[i * 2] & HIDEEP_KEY_IDX_MASK), so a report with one key
> event can still carry an index of 3 to 15.

Ah, you are right. Applied, thank you.

-- 
Dmitry
