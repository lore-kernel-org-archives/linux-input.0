Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796569016;
	b=uIfI1TopB0JyMxyn7WWKtSs0oFShpxUxcPd4NVurWwVxIwj7vSIeqaF/YZ3qmkYuUUdQ
	 c8XtZFHFUV/LnDPKJrKN883jiD0fjSB+k6SHDmrhhK6L0lrPAEKkoFecSAN3DLiFCQpgS
	 JsSxyClWEZ0HtDJ45FktSJ/qhsP7imDVf59DVvtkUnho06ZOvMjD5vBlUjTspsMS3OWAj
	 yirHe3RG2uPPshsYk7Oya9eIx1aFM41+CQ6asGr+Z/4DC9aQVtNNm8wVKlvwTMGto1tc0
	 S6pMzECV+xbzNnULI3rLoGimwlSmqFM/zPpgnhChCAIoElWAYx66/gvUN+r0Cbf5l4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
	b=gNLvn+3CW1x9zOUKbYVTHO6/iUPs+T3OowUu5xy/H2E/2ONiPkVpNvc0MUJk7PmRrI+L
	 P4VJVXG36xa+tlan3bAq+NFwQ+4e2kBuSH8K34/cNODmqkqcnegV5BzHsWyevw534foJ6
	 p5Zju90c+KZbSBCjjTPHTo+43XDR/ssM0fHAMxHT4qLclKPah79BqbThhW4KKbRWUm+yl
	 d3bZDAWkdtbUuP14MQMqTclItjZ/E0Gh/726crfOLHAYmeRb+C3csdaRcMqrr8I22Zsu+
	 uVoWJvUIertJeUfsab/YBp8Xx6voUAPvVJdFV3r9cnplnXsGfRco+5A5Rd/aDcneJzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHEyRrmb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0465606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 14:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0465606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHEyRrmb
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67ede48c826so1581716d50.2
        for <linux-input@vger.kernel.org>; Sun, 06 Dec 2026 06:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796569015; cv=none;
        d=google.com; s=arc-20260327;
        b=TG9yzqH5LP0UthBqZiN2d/c4oBQxDPtLOcAsL2j5SgC/cbAdAX2RV9jkBOpoAFFoLR
         8nJ4+JTlqBrt2xFyvWCaZjdZk9VlaJKIpfw73BrC/N6summ58uzOSVMA+j1ewAYBxtb5
         dbhlsXY3RbvQpDq0nVy2KHI/W46UQxvNz4Vwmt86UD7zLHZRqZS9oyVVGYEO3VjNb4jn
         tbpvqlPgfgvuS1Uz9o5FXFADmiYYgTam+WIxjwhw/mVz1EG+yOZzPy5/Rs7JZD+QiymN
         CqJtXDkmsdxEua/7cNJrPfQAsD8iASMgCL09R9uGVDkIGEhMzQ5Qfzb5fdIwyieSVIE3
         XIgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        fh=Du+cqBMU/PFIvVUFH8+ZlGjlytyaSgNEDFB+mxUFQyw=;
        b=T86zPDjE2ldYr9t5ecs1VAvlfR1q0gh3tykVRaZQzTHMkQREP8pdYRgvywKnZgTzLs
         KWi4dlarBY/qAaE7xXo7xgvi1giMkZksIaDm8AGAvYQ/v+M/YFmT2hTS0VADXkVjtScm
         rzksSSpDD2q2lVLXc8cbIJ5Biai7hJwVLIed5ngL+2Ntg3+4/UV/UC7FNj4zLaufH972
         /eJj0sBEap3lTI+5kAarQ9BXisAvVIOXt2D3ZyEw2oQozWklAHddbyRvAH6SKT+H+d/k
         LTevLgRvyh1OFyhnNBe8f8mKUJpHgyzogYDWKynb42ZIs4rYJ1b74o4q1vXOiAlByWEu
         G+wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569015; x=1797173815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        b=sHEyRrmbqLbktMOmezGvvynuefCetnpqpKOAHrq5Br+g2tc9kl32kYfKr9qQc4w4IG
         sf7Jj0Sqy9wU/5h14IGn4IzcgeaxTyaUOr91XJS4s0R7Gmu+rl8yiYxIAZlQqdjcFUzN
         jA5L071CQCrs4jXrDtkGa5ymCSIh8bmI3wVMhg3MY8evUvZ6oIOfDZphJVBnSFeU8LSs
         95Oh707M0psE4D0VekDPp8feEVaE+xg/B5YCA9zINi16p6cna2ACyF7j87hy/xt98hZr
         BiAJSfEPs6aVGiNjGdS5nl+TSlqZgx/vai+HrtVUIRl8w4O779F6/crTeRgnTW+BccNH
         BqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569015; x=1797173815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDOGgtDsDW2jd3Y4GrCnmliQk/qVndK/8Kqg113h2Dg=;
        b=zaOnNfSa+E8dD1t+hYVwuElwNtKanE0uDfUB5NIjZlv84h2M2wUJbFl9aNrBqz5OZ0
         kUPVvWl094RcpKIBgFzmcN8Tp961cxIE0BV8TFzhg7fvkZ/7FumaJD+TjyDHjM2SukNB
         I9XN2cSMjanuXwuMdJU7ZTpptTsjxG0v7VIBdZXHcmXexsvlkdr0RV7JdRvp5XLE2wO+
         PakVpIspviqLzbWll67UcxsLJg2JgqoowzI6XdyuMATdDdpu3He6fl2X3yaedz3K1/KG
         1tk/09anJCOsHpONxXB/ii5Onh/Z2ctsLOl6IrngJd3nKlqRivBH56avn0pCselNwWr8
         XOzw==
X-Forwarded-Encrypted: i=1; AL+hErGNkyGzDhBLmSXzafz0H+OOl0HEZLrDmWEV+/SidWya+OquUPztc0eQROMIklG960tZVtU4m9ORUaXKXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUHM3JC6pvJhPQxf40zbOVkrkY6b8GLkZXHuDTVo9HMs8C+mSJ
	th9KLL4F/xca5keVYbadD5jInGwRapkrHybpp9R0VLQwLcBjKDH852quDOR4877NA75nkx2z6rU
	eK/W7K9bowpAGdA5nVhv8Jiz39ABqBrA=
X-Gm-Gg: AZFdTZfzx8ukeBveSf1BZ0NeU4EVSYEg3N6i5OGsDs1ES6Ge6bYWaoQA7bolAo1zsYP
	IzC7o9Cu/3+OUmzRzka/eL+J9czF1QsfaYXC6MBjDDLurOzE/+RQx3m5GooXN7b6d1jANIZlfx3
	Sy8+kJLk4GE7Emtla36p1DAPK20AOSJ1gXD8xKbOhimzVFPiFhY5vQRf3Md6qlHpRRl0EELr5lk
	9YUgHPxoboU+QRR5Laufro58zm1u/zCGXNEwGrhtlkoOdLjefZxW+CXQF/yioYl7FQ8Jh6aj2T1
	44ofSPnEFnvilLjaLVVvSJjKAxDR/Bg5Nn8Z9LzsXlsICvlk/xLXjQhk3XmHBYvFzsi4/2Q8Zbp
	9sUQco8WYbK54nTOgsn8bykU6A9NNlXCh+K0rt8M4Sk/P4JQ/XGrZMUzaFjvzaDgvhGiSSLgX83
	J7nQ6zlRZYT/l++qFcGOsWJuhLDRepmHxVuNc52DwzzeibC97a
X-Received: by 2002:a05:690e:4791:10b0:67c:54a6:90cb with SMTP id
 956f58d0204a3-67f72479b7cmr1883491d50.73.1796569014965; Sun, 06 Dec 2026
 06:56:54 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130031927.557229-1-hanguidong02@gmail.com> <b416221949886cab1f7c27ad2b5831a0@gmail.com>
In-Reply-To: <b416221949886cab1f7c27ad2b5831a0@gmail.com>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Sun, 6 Dec 2026 22:56:44 +0800
X-Gm-Features: Aa3M54qHfObD41gUoxVusYMc4qiv1riOMqhTEOKXVwmW2QihNNhyo40Fl-MIX1U
Message-ID: <CALbr=LZXQSs0E+Wfu5sZSrLeCpZ+L-wWFJSqMEH-ZzPZrm6gYA@mail.gmail.com>
Subject: Re: [PATCH] Input: cyapa - publish PIP command state to the IRQ handler
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Dudley Du <dudl@cypress.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:45=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> Hi Gui-Dong,
>
> On Mon, Nov 30, 2026 at 11:19:27AM +0800, Gui-Dong Han wrote:
> > Add smp_wmb() before atomic_inc(&pip->cmd_issued) in both command paths=
,
> > and use atomic_read_acquire(&pip->cmd_issued) in
> > cyapa_pip_irq_cmd_handler() to ensure the setup stores are visible once=
 a
> > nonzero count is observed.
> >
> > Fixes: 6972a859601a ("Input: cyapa - add gen5 trackpad device basic fun=
ctions support")
> > Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
>
> Pairing a raw smp_wmb() plus atomic_inc() with atomic_read_acquire() is
> pretty awkward and asymmetric, and since commands are already serialized
> by cmd_lock, cmd_issued is really just a boolean flag rather than a
> counter.
>
> More importantly, adding barriers only papers over a bigger race on the
> error and timeout paths. cyapa_irq() is a threaded IRQ that sleeps in
> I2C reads inside cyapa_pip_irq_cmd_handler(). If a command write fails
> or times out while the handler is still running, the sender decrements
> cmd_issued, clears the response pointers, and returns (with the caller's
> stack response buffers going out of scope) without synchronizing with
> the IRQ thread. The handler can then dereference cleared/freed response
> pointers and run a second atomic_dec(), driving cmd_issued to -1 and
> permanently breaking touch reporting.
>
> Since cyapa_irq() already runs in thread context, I would prefer to drop
> the lockless atomic_t and manual barriers altogether and replace
> cmd_issued with a bool protected by a dedicated mutex separate from
> cmd_lock. Take it with guard()/scoped_guard() during setup, teardown,
> and timeout cancellation (without holding it across I2C writes, polling,
> or wait_for_completion_timeout(), and checking cmd_issued on timeout so
> a racing completion is not discarded), and hold it across
> cyapa_pip_irq_cmd_handler() so it is released before returning to
> cyapa_irq(). That handles memory ordering, the teardown races, and the
> -1 underflow together.
>
> Could you please rework and resubmit the patch along those lines?

Hi Dmitry,

Thanks for pointing out the teardown race and suggesting this approach.
I have implemented it in v2 (along with a prerequisite runtime PM fix
to avoid a lock cycle).

Thanks,
Gui-Dong
