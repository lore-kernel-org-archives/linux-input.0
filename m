Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328477;
	b=yffyfifPm7JJK47cj/y1lZJp5yIkhUvF+ZzVFIGjftgCammkrm8iepvFecWXiEPgnewC
	 mOJLkBybANgLWiVO0yz1cm6LEF1Bm6+3mqLeMOZNiNu6mxd+MorjXN/2LwAzb9iN1N041
	 tnvJwzhhzQoCjB7hrXbS2IZAt4cdMd+FFz0+zLUfXSlCW+9KwM4fwk1YB36GkWir+nmlP
	 bcEYm6RN2+xlK9nSt+ae7cExLhUwRhWapG4oVwakcxGi04tjdI90HipMT6Nj+jYlwePZL
	 kaqPUd/RoCV/uZXxfgxCZIGLQUIzoRHXOJSLicl3BjYvm9ZYcztjpZB2Kwx4Fo5ld9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
	b=NPG6yT9REymFWtw2Yln2R+FXChiiiPSPDPeQTkDLU88oMZM5dfNrNybEATihfFo0GyNq
	 uL/p6FY7rzQeXEqNHycqEr8u2aOlec5TNPq6z/OclSucdwGOSFvcShMdAZewjuByuwtPN
	 1EOlkcdEFOvL+cfWlN8Oeh5D5w8+8evOpwq2tGsX9hiaSLC76NFCoSBCFAEIWbhBNsPWc
	 kVoyj9IMFtCylb41FCOE/izYfsMxv0N04me7b9PwTpNjZNUCJXcSDOMD4XFgXB/pk0VgN
	 uCQ5ebUFZuJ6AY4nPPriBvtfBjALVIrdjuajGWT19df9tCt+BDhh1TF1kM01aVAxrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZQWswBS;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AE5606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77AE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZQWswBS
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7162774eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798328477; x=1798933277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
        b=qZQWswBSUAngIT7vqMBMflFXU+q8gsLpLpUiCBB93fvuH90w01E3FL0ky/XSZ//nV5
         wp+ZFJERNSNXiPhJxa1RIgujPMsoBxhnBVgyvB5cnj7fSj6W1SSsgjyuDtp4RNaWBADc
         wKjqWVxRsZJ3SPjjEwR00BQBj7pLS+q9XZ646jnhWlg16blk09v9DdiXCOcX7/ebREWV
         kYdEQYPJ5XGZQff1Po+7veFWnvCayK1046FJgebcg49tioLkHhYYrA+fUnGvZw97yrBu
         /7ARU2I88PloVPCtVDw+g0nL/CYByiZK+tpKyvId67ZeeKVgyEahGTFZeEQzB8NOchy3
         dq9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798328477; x=1798933277;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGDXupVatMhw27A052y7i0iPu8W521BGjuO5nHbqXQs=;
        b=SOx+E/TiTmrI48N7Thkvs/1jGQfuDYYPpWh2CueGnLWNhKkfg9Udp558Obo6SIn7pa
         PkwhVqfCT3+r/saVqi9xoaYEjl5DEU2WvkaBoUsoGDNDJXO8WA1Rn+Qt9o+3/cr1LJLj
         6UJc+NjbwWovYRp6QahdF9CeZcUGuGD5utw5optBE+o1sdob/lvn45qYqV2iRG3h/eFU
         k71j4KhgH0FDKf9a1Btv3TV1CadVABK/7ZcR7BJ7buikguj8MJfrYOoVnkGg6bUqdFhH
         mvIQdS7bryXbkPCxBguywhe42ULDQjuj5cz+PAd6geN3uNQg6F1i/CimTUY9vx6QB+Ba
         GgEw==
X-Gm-Message-State: AB4q+uFI8mzCvqf8IaZNdB1tTI2oa7XsGg3OSLoL5y0gp3l9+KMxQfej
	eeHcFcAALa6qjKvCAvEDvGeSIWSfQ/JgzblS2mPA6Lv7EqlVjOyVUQag
X-Gm-Gg: AZFdTZfWyq99vP6lo9QwZHNGc/Up0YBdP3D28Nh+ueUhNqbjTqIBdbkdjllwm6DBRYE
	KJOyjmtiYPZCbnNMm9RrofY3csQObWuKnc7GAa+DmztOd+GBML0myn/26YkKDL28JNhAfkXQYNd
	KrjaFws8uPT/etCS0fLJ6KheiuUaNvUXRL+EweO1wukaf34+s+QBJciM+UtL/JqReYiqmawbuMQ
	gEKkh9rfurRPx0G3FEg9wYxVognFvWudLCbFZpjDIQ28tJOMQGdHBjZvsevSEIolRKSytYeANS7
	JWujOx4ZsOxrme31h3h2uk03Sa8/AK03I3Ymqe5XKp5/bxvn6E1GzHveG7c2j0uJ/aUAuIgSu1T
	ZJ3loi4xcBAUWZQ+TzBNwR2ym/QTKIVHbvNwC7R38TPaY8ERlWKniM0NE7V1/urcyR0N7xLIuCa
	RQ6PYMwbdtjqXCgqlBwNby4L0ToyXRFk/1tZeXHWJzBm/s/mmeEkTkPPWr+5m3YP0CShF2zDG2z
	fBmJOlnv/edPtaeLdy5hiDR1mQzH395iPDhEGzkqaCAapsSXJO5m2VFV31aNgn57xMBIHt6yQTZ
	Ce3NYlSvyeGFynnWHfjF8YomEFGzJs5vnm6I0HMKxhM7e6t2JBM33nbbKFikG43SlxydoaB3eFH
	G5uXXY0FXYc7ut35lJ8dSRnXDMfIjPX8UawyZN9j90W+xIDq25fRqN60474HKdoTAa02/+eiWiW
	KTlXROUgZRJnBYTHIetCB6U4z2pZwjgO4z4nKNS4Nb5+15EISyM7CQ+idjyWHwnywGutJ8hnAyI
	WeRCc28gElVPCJG3TkH5nrhvuyjx8pGigjdfo35egY=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr22053718eec.7.1798328476598;
        Sat, 26 Dec 2026 15:41:16 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (200-149-63-10.user3p.vtal.net.br. [200.149.63.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm29008806eec.27.2026.12.26.15.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:41:16 -0800 (PST)
From: Gabriel Aguiar <gabrielaguiar96@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Date: Sat, 26 Dec 2026 20:41:13 -0300
Subject: Re: [PATCH] Input: xpad - support the trigger motors of Xbox One controllers
Message-ID: <20261226-ff-trigger-rumble-xpad-2@gmail.com>
In-Reply-To: <sashiko-outbox-289293@kernel.org>
References: <20260731054159.1982164-1-guillaume.casal.42@gmail.com> <20261226-ff-trigger-rumble-xpad-0@gmail.com> <20261226-ff-trigger-rumble-xpad-1@gmail.com> <sashiko-outbox-289293@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [High] input: xpad: build fails with undefined FF_TRIGGER_RUMBLE in
>   xpad.c

Thanks. The build failure is expected without the series this patch
depends on (linked below the "---").

> - [Low] input: xpad: trigger rumble scales to 0..127 instead of 0..100

The range is a valid point: the GIP specification defines the motor
levels as 0-100%. The existing code for the main motors has the same
problem, so v2 will fix that in a separate patch first.

Gabriel
