Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378280;
	b=vv4OnIQWkTTxEP6KrYcbPT179nbo24GAMf6S6uLp89z990RfIvtVIlJ9TH2oz1Ac6sNj
	 ysPs5b8fQjAxKwY/DX5VzHVwVT3lka1enKwNHDOHmJWyk5whRcV8mRYjw9Ov2vM0gBaXq
	 iQgXqkk2GgeTXNp+R5PeLjl+lDq7rB257d+8kAHFRkUC6Dg6wpGmGX4SiNXrgR1qiIkpx
	 CS2k8NURudmEZOFk95jQ8RD1HqfskSvYyluDItl9OWz7Jo31yoAXrAsyfYmSzBn8fQk+3
	 zG4exwwxjCPboqhWnJ3l3KRLLpRlz5ad/HFTam4eb6SnxRkK25Eiiz742TDIIF52dlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vCW+tfk9jEtHZSuREWYdP4HdevmcgySvD1ePqgFkZBc=;
	b=ImsMAP5M63w6Z5jLyrYQtDhKljZ6zGYJC5/rDVFgsWstVOvsIPoJnrj8oyt9Ei5LJtvs
	 Cy62Vroq/0Oo1FYA7E4r/evW0QE0RwlRVaVTh42NP0uUUE+jykzADmXHA1ZS3YapyX2Xd
	 yJUXJS2Gtb+9JQ/gOoWd1aMdssV3JqudW4hOpJ+Y5Zb0qbdqT+04c7LCgtuWFzjo6GEzG
	 wa+a8300m7UBSws+BpjFHfTr3yHHyjXbUKksIfHJ3oWqespaPgiuWzSIrBzYJLXgxgyHi
	 6cU42qxM6+NAnat771Tn79XvTXc/mIyTiUIH5G/vzi/EV9pX5BWDRKNtwTyMMOk6acg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tGhn1/H9";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196DE606A329
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGhn1/H9
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386d1859e1cso1081117eec.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378279; x=1797983079; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCW+tfk9jEtHZSuREWYdP4HdevmcgySvD1ePqgFkZBc=;
        b=tGhn1/H9YrYsVjWSKnlIQBZoOc8ZgmOKozHn5rHTgne3VL+2yOvmN62VBJiJ2sixEa
         hn0DmIPfnucTsBjZcpOoVI2iTe53MsZajpEB2JlLAaSzRz48EcUPgt3ASOctG+l2+7PY
         EiEINMAEXKw1hWNzDl8wsDkC2R13Xzrnz4Bq5d2x5PRxsLAsmJVHWy04t+qh1ZX06yGu
         jb3B/hYjQjgC6U6YAECcfyMqJz7Xd6ypOTQCN2FI81F5dgtBeF2eaLWnVYTDxdGPzM+a
         LjUC6zi24T/QdK6JugcOMSMNryvDn5xGcDEdSIFMDtR3AGZlaKCoqy77dzj3j84y1lSM
         5/YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378279; x=1797983079;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCW+tfk9jEtHZSuREWYdP4HdevmcgySvD1ePqgFkZBc=;
        b=HXqV2MqrbdD47LOQ6f50fOIj0attm0I98h5qwW7V7GbwC2KCxnSVKdut1tfe4ma8nh
         0fOkeTwWF1/yrVGaBg088QTTJOoonZGCDeuU3GTQ53jWVIlzMTWoWtyV6VkE2faWfGqt
         RE0cz8rGmesIM7HSrjHKYWT1oYWuv+kf5TBsqIqM3YcXuZEX1LFFpp8PAmwhefpnBZ9q
         VcTvTrbyrHVwRsDAOXdZPCAm66MpEplBPTjpCZPWK1cS7lCCHdjqMfjMU2Sx7rifNwYA
         HXOZ21q7QdbfyY666rsCBkEURsFqyb9/nnSpOWouWTllk9ZcTcUNr+eiFo2uqbePQyuP
         5ZhA==
X-Gm-Message-State: AB4q+uGveF8bOCbLNN1Dk8uBtzXU0fvRrYgTV/1DzMjt2/X4R4rbpx7n
	5MbSz02mEOIXIcqtp75bPC670Cf/DRZO17AGWucS2KooASYXn6A+6oFdKQ6mwA==
X-Gm-Gg: AZFdTZdz1R20bN09ESV+Q/jISXfU8PzmyzFzJyS+6FxQ0eq3idgIZLu7+X+EP1yXjMc
	kXWF8N69VFYFldYs07hUwKqXGKtG3sES+rlIqbnUlCJeBolVc+jAwv++EuwUA4O7ZJPJ8U3kpsm
	BVO4J1xEin5yO7D9BE6AjVNplddMItck01IVGTZX8H022J1qedwvXYHuB4NHIMji8IxrgxRoNqL
	noFt0GmoEpDJjLvlEQjySD6iM9zIV2rR415LEXDwvOyuu6+UjOHgJq5+V7kAiuntkHw65aDAyxE
	FDuRiVh43DsI8sz+eGqd/XTzNlha2rTfPjhUdZl0aTEI639ktFTFgzO1aU62E4Sm+nSFsxnQyr8
	cIi3ZsMnZ/g5oYZFwxFL6E44awq5h5j1AWzTdmC349Q1M/WC8JSYMFg1TtVQcabT+V2V3Uy2qzv
	bIR8CxEatDSlOR74lAIpvS35sHBiXHrvdKD8C+hojdZM9q4hlj9/YY3mUHtDsNpqbHgccQ3Ldfm
	TcPIQ/ZpvXdmtsFgX9G5PyvwSrofuhZcndRTYrLA/DCFAT/MjVgvg+ZNZm4oZ9kjNGU9xoisE+g
	08jQGcQc+9ITiqfFFzm1HSAA/NSjNIBD3m18ABLUyfnBmevI0abv+0wJVUUs3SpbALbmoGzQFgx
	1xa2BQO2w71Rsbios
X-Received: by 2002:a05:7300:23cd:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a57b5e92amr274718eec.15.1797378279130;
        Tue, 15 Dec 2026 15:44:39 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm7457582eec.20.2026.12.15.15.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:44:38 -0800 (PST)
Date: Tue, 15 Dec 2026 15:44:36 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Thorsten Blum <blum@kernel.org>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH 2/2] Input: amikbd - use ARRAY_SIZE() in
 amikbd_init_console_keymaps()
Message-ID: <ayHQxmP6vh5fmR-7@google.com>
References: <20261212162655.296507-3-blum@kernel.org>
 <20261212162655.296507-4-blum@kernel.org>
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
In-Reply-To: <20261212162655.296507-4-blum@kernel.org>

On Sat, Dec 12, 2026 at 05:26:54PM +0100, Thorsten Blum wrote:
> Use ARRAY_SIZE() in amikbd_init_console_keymaps() so the loop bounds
> stay in sync with the arrays.
> 
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Applied, thank you.

-- 
Dmitry
