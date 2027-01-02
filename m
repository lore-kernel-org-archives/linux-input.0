Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872229;
	b=YRcSTi7gdeJWWOFd5qbcqfMgvVptnFEHvTBf11NxVKSpoOhrGGsMMnTxeRFH6b8wc1SI
	 PDARMGvPlwpE0+6ZVv6pJ2jrZD34N4h/C3kn9fIRx0vofalAUofQiusnZB3VX2uvHN6JC
	 V7NPEETa3LizgtbtiSkH74zo7JMB9CNGwxMLeE2EGQfNDDgAw0HzudkvTcHTYa6q/fRU1
	 3GUUQLO4Pgug7hbRDi2DoUkG2IasYsNTkEbko6u6UH87nX93w0pQr5ShOPm0MpH0lPStT
	 epWl+2XcSotPPWnysC7Ji0D/G4IaIRFr+NwTzDlk5s8LnOJnaaNeIvAXcLABxZy+9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=;
	b=sApnj0rrTuscghaSn1MSZFXKLxKCVKRoxCPYhF59eshFTFKHY0UZT1PGLvdJTCqAXhR7
	 /8kwPDBG7eWSsUZPzrewwj8M6nfnbDApu7ap2bXP8LEHKX2uorp8XO1qSOoeqg06SqtPO
	 Vix0WM24Ieie9MOKrDnqEGIiJ+ZaZJj6AmKTDVao7LrKH0EXmKq5PG2+Q/rUW0n7MkTiu
	 kETf0EsEfM+weH+RhmBFpIlJkAbagp/jNgYP9p/cnX2GoRFeXQ31M/wr3Uqb4M3fzbQDP
	 rONTK/gBSgWJIKu6Lchal6diPFzxH3P+qBHmqo6JlQHqKzYYHpNkXoB8Qt//LJZN6Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1Z14nkz;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44C0606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1Z14nkz
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so11049706c88.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 22:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798872228; x=1799477028; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=;
        b=d1Z14nkznaYgYNxI4ngnNqH9Z4g+Z53XxO8gJIg5LajZa2EmOyHvNesG6BhFRxYb5r
         EGZKzv4RdDCoYl7ufQnJ29l9U7YUKeOaqRhi7cx/WE5B5MqqlajXUZ22swkXFJS+2+2E
         jiOS+7rFWck4dPadNec7ApOQ9UnbuSFkCnDY9NGCqv/uN9KQcys2Snb0275XUiBecKal
         knXDLkl/QezD/9YrGP6TcbSsqasenLSWwmD7WW11mkc2WLjG5DDJZVPRVactmX/g7ans
         gxM3bqiQ/yMn2elyS0igZwAR3KMivmKS3/9sA9SVgrgDkHJF7lHxVHTIth0gD8B238Ch
         X7hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798872228; x=1799477028;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AT5vvljftcS5Rx/nMJgFkB3FxLSCt+BX5Ln3jw+Uqc4=;
        b=adllnRWE44mpAkCevWubicyoKzOHdOkd7vsbAA5pjQ/VmxXzInmAOh9FnPVUlH6cXb
         IsgTJtGkY+z1c1VdQw5fc4g6/sJmIqyBuqhQfQRPT7qhykIXFDo16yulYd2LxwacpBC5
         vGxnq4wWN/jxob6MM1pWBba9opc1fsIFtic00x64yn9WXmLIfR9wtHnnC7pmUDfa36eT
         ChhvZ0jFQpODlVBeTxesx/c+4US6wy0mn8ksbMRO7V+mnNF/Z/H5Rpgegju+3svCWah9
         r7feAvhHuP+erw6fPlwWQvfeuyRpChAdbfTKXy+w8nENpLmqyo10jhz/ZsEyBauU49rR
         qdpg==
X-Gm-Message-State: AB4q+uEdacYXwGCuiCCgVtC2P3WX/mvUaSOpwTstsorAwA+4sTldRnqg
	ublyg/VjCVafGIAtR5Rk9E+lC4BTKmTxZqyft1+f8hZNSwIeik/8ad8/
X-Gm-Gg: AZFdTZd0tH4NMpR7fhMHNbZRQ8Bhe+3XSp5vPu0bIL5HdIdyb3dUyiutjntdxFnxPXZ
	zjLOr7ZtSYJI/rfd6k7h1x5mR+03zAQD96OQSGg5CONWRvrzcg1EvYyXn+5W+9/DbAHjvnDBHOC
	SShBdAClj4KyxrgMtwlLk1oKdKIjpDa/9IX/6VXujyscBN3m4mKZJVypLNkgN9JYfcx2wmNmNY6
	JX13TTk2TxXGW7w+fWEvSiw3TnTHMUTJcsvDW6PMLu+p6Z6bNLgszNrHhXJyye3jTT63zuOloiJ
	XjCmM0pEBo37CGQjTU6qSPljVcC+xLH4qfchFlO2xIdRsUJOVdD68MHh6PPMyFZ8tPL31d2d53h
	yLJmMe6oht/zD42xxeTYTwTbRtcZTXQS7oM7i5F1OwcxQFVy/QqbGlgMBqeYPDifnvc+XlYLGKX
	ZlHuLAWR6zu2zwg5RijO01eZbsquNpoqH9mQlYRMgaETHj9SVLV1HlQ9c5caWouPk3TCK0c5gsf
	5yzU81EbsH7iJuErKCOmY8h+JbA9IJeeqz9/sV9jj6qC6zMtG4D9lwGVIrT77c8fYEcc1fvPTne
	aVtd4sp208ib6nKLCQM4CcRdwNhRv5i7haHMaeShDzxXwnso4D7yAxWW60MsxIWlNYE9SifamzL
	6W0RsBMPvshz5bHc=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr32898374c88.10.1798872227673;
        Fri, 01 Jan 2027 22:43:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:f140:d6db:d93e:6d3c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm120109449c88.13.2027.01.01.22.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:43:47 -0800 (PST)
Date: Fri, 01 Jan 2027 22:43:46 -0800
Message-ID: <11166a6e7d5d467ee18b92a08179dc6d@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>
Subject: Re: [PATCH v3 0/2] Input: stmpe-keypad - fix out-of-bounds keymap accesses
In-Reply-To: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
References: <20270101-stmpe-keypad-keymap-v3-0-62ca78e3e65d@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maoyi,

On Fri, Jan 01, 2027 at 02:09:23PM +0800, Maoyi Xie wrote:
> The keymap of this driver has room for 8 rows, but STMPE2401 and
> STMPE2403 support 12. Patch 1 sizes the keymap for 12 rows and rejects
> a matrix larger than the chip supports. The code of patch 2 is
> unchanged from v1. With patch 1 it ignores only rows 12 to 14.

Applied both patches to next, thank you.

While looking at this, I noticed a related pre-existing bug in how the
driver indexes the keymap. matrix_keypad_build_keymap() uses
get_count_order(cols) for the row shift, but
stmpe_keypad_fill_used_pins() and stmpe_keypad_irq() hardcode
STMPE_KEYPAD_ROW_SHIFT (3). If a device tree specifies 4 or fewer
columns, the keymap is populated at a smaller stride than the driver
reads.

Could you please send a follow-up patch to use get_count_order(cols)
instead of the hardcoded row shift, and validate row and col against the
configured matrix dimensions in stmpe_keypad_irq()? That would also keep
STMPE1601 from emitting bogus MSC_SCAN events for rows 8 to 11.

Thanks.

-- 
Dmitry
