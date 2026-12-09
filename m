Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796442;
	b=MSf2BHSb3ongGIEYcfXmoNCidKh1ZRf7S6PZ+a9S40DeZE5fgyl/hBG8yUZviQ3IxY5q
	 j1TL0Z1C015pEnGDIsYQib1TAG2PBTkRXrDp3ZjHdSVfa+3xFtY75zR2DNkR1h11G4QVt
	 qjz4tKOUMR9cR8Pe9z2YdR2nRD6QdJJJZqfeluFi2UaJG/SjPBd6JRcjIM/GhF++b/K7U
	 yTFaKFHxEz3GBacPdTftVr5ZuYPvDyOvRvvvTVe2N6nm2qgI541w9rPMI0s/D7D03aEtI
	 4grAh5kYeosQ39obI2lW4dFO/uLex+lt91Fzch7DrCZWEwVpQEZyBgD8wD8SeVaLCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796442;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=pMcTyNXPbYsvHnn3sr8lnhzf+7Bol7b2ztFsrubbL18=;
	b=n9QstlV55eTcG+g0AxJEakI5vCPuxaBu3UrWRzovrqZashvS71y4Mw6t7BtLTWVlZ6Nh
	 +yHHKZsV6NGaY4kFh666UiZI8JDQgfqRZVMBtjgmMJIfX5e1raUXkm36G+D4XbhZt7VDa
	 6nDuOLR4OEQirAoZOnbOsGavSRshle52pYMEZ7vg8ulUXF2wj8rLjdDMJXyE1tK0+iZPh
	 HINNeLrMQEuRRYIzuSIWyOfHGST2p5/zT5x8z4TlzQjWv2lGVwYvr2Tw4XVNvEjFXxhrX
	 R4X5zmaaR4JlGsTESRVN5y30U/TRzAjulqOa+GDKAxgZ9516a6hwRqLBa1ZEhLcJ80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lyHnh9PH;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA3D1606A31D;
	Wed,  9 Dec 2026 06:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lyHnh9PH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=pMcTyNXPbYsvHnn3sr8lnhzf+7Bol7b2ztFsrubbL18=;
	b=lyHnh9PH0c9VxwAallgwpkYMPr68BDDMELN0NEj8CZh9oyDNdi42EcLIsucBVl
	sHJECEKvUhTQmCRmWsj2gsc8PABxdbVveVbc2NHe5ncT1++m1VmOre0tlYV8JKv+
	fw8sR7Dqzmo8/wWj7Akh8kvq7IM9CsncSva5LkFEkzNss=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXQygQ8BhrYVRCAQ--.445S2;
	Wed, 09 Dec 2026 14:07:12 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Zeknes <zeknes0202@163.com>
Cc: Joonhoe Kim <26rote@gmail.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>,
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: aw86927 - handle the AW8693X play and boost
 register layout
Date: Wed, 09 Dec 2026 14:07:12 +0800
Message-ID: <179679643272.105148.13923061759014878370@mail.ustc.edu.cn>
In-Reply-To: <179661800997.426268.14973275805120373288@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgDXQygQ8BhrYVRCAQ--.445S2
X-Coremail-Antispam: 1UD129KBjvdXoWrury7CF1xKr18Jr43XFW8WFg_yoWxCFXE9w
	10y348Ga10qFsrtr1UKanavFn7Ga95GFy2gw4kJr13A3s5uF4xJrW8Krnaq34fGw48XFsr
	tFs5tF4fZ347ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb28YjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCF04k2
	0xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j0v38UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREPB2sXQaNxMABBsG

You are right on both counts. The bad bits came from 5/6 itself, so folding the
fix into it beats sending a follow-up that leaves a known-wrong 5/6 on the list.

v5 5/6 programs AUTO_BST at bit 4 for every model, clears BRK_BST_MD (bit 2) on the
AW8693x parts and uses the software tracked VBAT mode everywhere; the AW86927 path is
unchanged. The cover letter quotes your register table and timings, and 5/6 carries
Joonhoe's Tested-by. Zeknes: for a Tested-by on the two TB323FU units, send the exact
tag line and I will add it.

This message was prepared with the help of an LLM coding assistant; I reviewed every
line and take responsibility for the content.

Thanks,
Qianhui

