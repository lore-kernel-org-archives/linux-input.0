Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518235;
	b=krLLinJ8HbkrcG4t+a6urcuedRsewsAsaTdX1EcS0nKHMdWiHtQUa0Kzj8tOKFW9ntNj
	 chNyn2fQpgZ8Kqm/Jx3Gj+RM5PJqrihanXYtBdzhgFTgdprfsyNIsV34hubeCypVBghH2
	 01lYZYwnuWZpqzZRhuTmSD9mjUEzyGOWBjuQQsjhocJyGW8wCSoSI123vsx2ljbqjYzks
	 cBtGhReShaEqcy45g44mLHbyo7FEPlz9RmTpysCMsIG4DSTZgVq3i5YlqrRveRQ0ljLeo
	 Q7GcRWSiwzkm9rse++VCeAhggNrgWFjnvGf93HW9SoUwtloR2s/XLapOsbF7xofAB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
	b=DFqPkrG/KzlP/pJQYkJA06Mc1KiMKsjPj/kNIEs7V7dZ9qZElGoeaAJeaMYchl50EYDv
	 Us50hywzJoY7jn61Dn0jG9ZE9HxxkpoG0EywUO+vXCrihLEJSbs8JEqpQxsXqvgvqTV1H
	 X3AAYM0DMjds15G8kHw8ymUvqbSQ9ifUWqQtkgvgpEvV4hk2uSJPWcECMT75roMqrJvje
	 ovVLDBsH15x8SLxQvBZNTBK5x37Byzen8x3r8scwmKoJGgCi+sLrn9tWeycYC0ujg1LBO
	 JIk8FWq/9epodTfrcDt+R3GlOP38XU7pzJAFbNGiDzjaNmMkHDkcDJOPlXIqM1n9vXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC7F606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC7F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKXcz11d
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso13029583eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798518234; x=1799123034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=NKXcz11dd9OCW197peitMu+6FoWerKyQq/N73xV5/BAa0GCkL732oz5Q0KXgKY3nL0
         w3jOn4dmXR45bVJ0Ma8vNL8nHqgk76Ws5eZWT441LUsXGr/xlNn9eOzxXwPAqPb0vgog
         qbSeOdMjuFuE7WWEuYzeCNDcYEYihBOlgqoxMazmWmd/GOt6ewHMIHkqRXAO3pcTBai8
         5PmDh3IDUMOCNJhAQLVrP5e7oTcffM9Zjq/jefcDR5OnIfASybeQ7V/OB+s7Iys0HVNO
         YFjipBBwzQ/Scmvggc7LG8iGPW4ftrm5ktC1e+QYqgXdoPfLe6/gRnVhzJ+Ha+sV7nGC
         8wvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798518234; x=1799123034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xrz8u5I1U9Onv658ZpFIpSMza4BEbiccboWFyScDlvA=;
        b=cAjQxeVOWtYcC0oLJ1JwFrZLZaiUZnzjr2EfQCU5/KpW59ssJFZZRr1MGsodMYcEgm
         j5t513FhxOvOAyy6Y3TNUtjkwLFI8OCzmJ0QyX6kktw5wGc8enxn+LYBaZgRFGOte5oA
         1ZKh8FIxcmSo26M22zyp0n/sxqCfQROoXuAvwa6ZXBN8JVsuBMsYg7Q0lsbr5SsRmO/Y
         aH15jmh/lOCmGLQY16is9hA+UVYw2xP+M3LFcrcb5MIMpsnClT6vHHvH96sy4Rwapod7
         JaNMt6PQfqEh/gt03M0TUDVOxMuQpzLkr6mmFCYIUpU2GfRGgmPpCMvKdthlYHfjFHzP
         /D+w==
X-Forwarded-Encrypted: i=1; AL+hErHS+SyaWoyqx56HIAxiJzgoxgrQbx9p4nYBsWesC5GqQB2VdIb2yjk2PQVhbykIvg5mabwUu+3w9s68EA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWed+bOpDsEPOovIr0i+IPT0eMYiK8BGhT29Rokt90HjA2A4Vg
	zkzcpD5Q463QYGUL2h/oe7E8sAOSHhhOzYjGGEOTVTGc7hO29Xe8PAtt
X-Gm-Gg: AZFdTZdRmC0bBgckG8TD9O6GUukPZ4sVxkw3K9Usu0zLp/aYoYadvqWBs5hLMaOs36L
	I/3dTVAJVOqPn5kRmpQQPYH/D5di7/GMDMNBQVp3KZp9r62MKXp0dyZ9Fhf/0xt0DsCrQireVaA
	nkR1IsZ7TUFFakzlvIauoCeUN4GZLJnlFcQxw9h+QvTqXVmIRPhdM4lIS5g+DJ6DUh7WA5zQGKf
	k/xNhqiWeZOEmPJw6UkaUaq0K6EnEaqRucrPBT5Mq1qPqYlp5EPTCJy/NCeeg+wz2xdLbsnzt7y
	/yVn2KqpGXgXditNHrIf8Uyjtc0O0jH3++a4RUalrd/EJwn95HFsA7ixeaGLFW+grrZXQVPSD4v
	7q1tqS2l08S1Bib63YjIYsqer2K27wmDNzhGuKhgr3iuukoxg10G306hxYhvxMvA18vEI/3ed+T
	irAdqgnwpNZnB/uua8OX84soXmiaUGlHCJkiHJuiDKtYGxUDGjYMc35iwXjp1EFtTH2IVA3fP6v
	GQNCiQxIEAykr2ucr44fXeNNfm+mT+o+vmLcsuuP5P/wg/JSdVuQQe747h+4/u35XkHeGUPcUAq
	70LRKDSxppUzpAu53WNHrhAGXrWeEvdxIbZYG2WE4PoyWRVfAtyu1k1s/TIJ0tuagckjSWqru03
	r6rybE04udpmopO18vyoQrnINQwe9H56NG+KPP3RDPS6B94CjSq+emU/ZaJlRXI/pkqmczNlfh5
	RWBqtkIc4kOr2USuh/7Hrw0L4WdJo0z/RuOOTAGQlkiw==
X-Received: by 2002:a05:7300:a90c:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38b142e5dacmr33818965eec.0.1798518234404;
        Mon, 28 Dec 2026 20:23:54 -0800 (PST)
Received: from kdev.multipass (mx-ll-183.88.46-196.dynamic.3bb.co.th. [183.88.46.196])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm73197282eec.15.2026.12.28.20.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:23:53 -0800 (PST)
From: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
To: ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com,
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering input device
Date: Tue, 29 Dec 2026 11:23:48 +0700
Message-ID: <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143800.461-1-ammarnegm2023@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com>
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

Hi,

I tested this patch on mainline 19ccdec18fd3
(v7.4-20033-g19ccdec18fd3) in a QEMU VM with 8 vCPUs and 8 GB RAM,
with KASAN (generic) and lockdep (CONFIG_PROVE_LOCKING) enabled,
using the syzbot C reproducer for extid=1e2ef9bcb29af666b2e6.

Without the patch, the reproducer triggered "KASAN:
slab-use-after-free Read in atkbd_set_repeat_rate" on the first run
(1 of 1).

With the patch, I ran the reproducer 20 times: no KASAN report and
no lockdep warning.

Tested-by: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>
