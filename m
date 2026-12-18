Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565312;
	b=rg4hc7wIz67tYTqaB8w5mAz6+1L+AhlSTXUI2GX2yg1PmBTR3Sxo2NKFfv2s1GCvetYH
	 JOGUoYboU6+YD1zU0dgezwYqMoFUWK7elp7D6bgUwMeLDD0bW9x043Tmbf07dHF+qydFx
	 Kl6B4ulvZVsMQ4wOVGS7EWRIPLrGomT4aQHL8Qt0xu7cJmAXtFhwDfmYz5hSHdNIZkfBH
	 GN+2dssxug7g2cqiyYQIG59cafp3GzQHv//xSMvOBx9MRzMdg/LukvPZ89NmPw4R6Sjlo
	 YgZsmC+cT8EHlrR4U5OpNXzjKygq2s/U7dpUmosDVjJBvi0z5Jx0sADxwrsy9B15qJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
	b=hjI1/LO2HK6SLun/qj/hcgjUe9qFO5VJuIzkXCsY7ms2hK2xvMX4oD8exVSefgWkF4kb
	 ig/dMwEh+/giXU1x44qHyDCBYXNWzWAsMFAAgSrKsmDzib+fST07w+fWLZGu43kggBKSf
	 ChhhwfZWq8cZpHfmaJfjhmOtR/15eA7Mk29jOPAWxcbVdhuj8rq7W0B4tuSkTrdm9w0a3
	 2USf4ZU+EPDb7jwNa1Roz9g97IWEazz4K251b3u1flgpbzK6OE+qXupIyXCYyubEdhHev
	 yb3AMh2uvP8IWhi1LFZNAIw/LFq9E2/XAJP599f76vh7jtiOVm6GnDGSo2j+LrnbsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5MoSuNB;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B1A606A31D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 03:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5MoSuNB
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94d593e82e8so134676585a.1
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 19:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565311; x=1798170111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
        b=D5MoSuNB2gGxsbCPwrlSkFHS2mo7UpohX+oOIo/3nQ3VFTQ/nU6zEycoaQ+fotL7ea
         iTcdrXiOVKhAaTEdkhe52hctlGwxe2B40k2uUsoEDe0Ai2rfmaFawJufnSga2OJIo0Zv
         bVxt9MmTazF2d0781f0aqyoTS1GWwsb4XwrwUVTCc4/wfg+bZOgzKi/6oNOWjpxd/gDF
         y0k1hrzxoiNrTdJW6I/j7z6gECQLUFAligB2NdLeeFcSziYYGq8KndrjErS83zYLkm2v
         RkgBVMcAmEeid7Jvy6dGGWUoDHtz104L0ijoTVQ11JDghc5WSXq03x72RZsYFuRyqJGf
         84dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565311; x=1798170111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9pkk25Tg98CDF6GuxDVNqj4DDtZbxOepiDzx5eEMoU=;
        b=2ijErKdi1yUovyERSOZFFf158RUsJEi953zqbQtao/Dg2OLcDJhAPweq4NFYrlICf9
         G2ygkl7sR0g34L+ojLnNBJKfgDBl9FlXJcNeBo6e8lcqioXLo93B/eJhcE1NpaJ9I/X6
         kNz6CKOh/J/c9Np5chff7HrmfyXl6oPOj9jLWD/F7Ii1BtUg3a490CGEhC3v20tfzSfx
         5c6WG7UxA8bZQeXdr5nAdd7mGRPl66pBmdoTt7rUQOJOVIIC68Vp/o0psb/t3ae8/Fcu
         N0Lq6E0TWS7KSFIAukFFAU/Eiwlj3Q+f5cfucWTPLsn/me7hSndgAnaeveIrHsnVIzON
         INng==
X-Forwarded-Encrypted: i=1; AL+hErG2r2XmOdj7dTOIT7iTH2GSO5zTLQLUWt4XsToB/o2djEXHouiKBKLa19c5Xl6GGKRJ718UdhOf0dgvHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcQnp4CgWr4LhLZJV1RRDNFacinsTt8yRKUmyJBXib/6iTCZrC
	E6BiJ5hsRS9MtgpqKlDTba3piCjRiyYQz4yKif175YQwgdHQxyk54va6
X-Gm-Gg: AZFdTZf2rSIr1NgnvUWLn9IxRMpIFzXPIpY2lH49Vmtw2kb/a/AByKp8bGftlLGemkW
	euAIXe0GOLezRmMD9MTDBPU1H4uVc2J1ZzmaVoJMILUSVVtIL+Sj6jqQYORa7J6dQkJOyzj7dST
	qzR7v0EIVpP8tUYP7/PUnxZTNr06BqWncmFREV5QOLSZ49XbV291nzgog97/wG0UsLZwYWvwCeS
	P1VppuQk7reMKKoNiF5GiwDeU87YNnyuTPVL+ugfl5XGcxJZsHLivcmrNMmQtU39LHDdG1N4Uq7
	otL22zye2crt6QtigVpxNzIpb3dRDcyeLPGyYwP+DVjdGarUgNuG3gLBdr4VS66qsBbGWJjEf2t
	3KD/aqqYqaa64ge+lLydZnLy/oeopC+VJu7VhP+55Xk3nPj+3EC6xEmI6HUQyxA0lkZ05hBX0mE
	zLs6+ae/WPe4AJA39w74J30OMOocrWck+4uJa8YABrSeXhll48lVTM2vAFQNc98/nRzw+kbJgwM
	CwcY3ycrauWIdGQqr+ns86I1MYPN62T73ItVX4UpXD9j0CKS+5Znr9YzCuCMFWw3zmx9kNGKGVD
	ugF5kVbk46hBzTyfU1G6UqStIQuHFpGUGd6U012gXiGfPatTfXMf7MPXkq4L
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr620433885a.51.1797565311084;
        Thu, 17 Dec 2026 19:41:51 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df7249asm577253085a.11.2026.12.17.19.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:41:50 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: dmitry.torokhov@gmail.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	kees+treewide@kernel.org,
	danilokrummrich@dk-develop.de,
	linusw@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] Input: ps2-gpio - Defer serio interrupt delivery
Date: Fri, 18 Dec 2026 11:41:44 +0800
Message-ID: <20261218034144.521851-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216105046.QKt48ym3@linutronix.de>
References: <20261212110917.99844-1-shanshanzhang711@gmail.com> <20261216105046.QKt48ym3@linutronix.de>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sebastian,

On Wed, Dec 16, 2026, Sebastian Andrzej Siewior wrote:
> How about dropping that IRQF_NO_THREAD instead?

Yes, I've dropped IRQF_NO_THREAD as you suggested and kept
IRQF_NO_AUTOEN. This allows the IRQ to be force-threaded on
PREEMPT_RT, so I've also removed the RX FIFO and workqueue
introduced in v1.

My original concern was that the IRQ thread might sample the
data line too late. I built the driver for ARM with and without
PREEMPT_RT, but I don't have the hardware to verify the timing.

> Also not sure why t_irq_now is not a local variable.

Agreed. I've made t_irq_now a local variable in both the RX
and TX handlers.

> That disable_irq_nosync() from outside of the IRQ handler does not look
> right.

You're right. I've changed the external write path to use
disable_irq() and kept disable_irq_nosync() for retries inside
the IRQ handler.

While checking this, I reproduced a possible race in a userspace
test with mocked IRQ and workqueue operations. If an RX error
queues a resend just before an external write, both paths can
disable the IRQ, but tx.work may only run once, leaving the IRQ
disabled.

If a resend is still in progress, I currently return -EBUSY.
Waiting for it here could cause libps2 to accept an earlier ACK
for a command that hasn't been sent yet.

Would returning -EBUSY be reasonable here? Would you prefer me
to send the write synchronization fix as a separate patch?

Thanks for your suggestions.

Best regards,
ShanShanZhang
