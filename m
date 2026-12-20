Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757960;
	b=myRlDzcBrZ7J8Lh8L5A1Px+WlVFZwMeLTjHyC6wcZkjFhqtfswnR1y4OS6JGozut46Dt
	 luYZJn+/6vFN9m8X3Ca/JLIL4Rdyhu3CU8ozvabP2xCRGSXTllvaD1OByTObUGKMY1cOG
	 iWm3R7iFjYzd8+HpNDlfT3QyBpfCzo1JJsewm9uJ8cRWNZcH3qSPO3O/DTrmX7a0pemYM
	 5cHvt2j27zeRlzUp0fr+i7HQFUO30THiGbv9AKfW1xRVv9pgMUjvc9GUfv2enorKFe75S
	 uPcR1bcH34GS7WG5I29p5ff7lODfVEGEWegbJpF9x7lD/A56GD3aJK0BWOQqOXNI0Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
	b=cez2tpF/HNhCk4rn0Jcq4SGS1cWa2izecaxNl+ryO3QPuJuGdhWZw12oDLUljf7A3Env
	 sGUz3ChuTt4FyBbkwHVeinInZcHjPqkWefc6HGrVw/PELs/d/4Jx5uTEqY6Ubqnpo/jH0
	 W7759OEShZmMdMHOiUwQh4K1UAUZeKyPFn3eOU0toszJLCRLPTfj5x5Hdm1H8stcWmviB
	 +3UoCSbV6Dr98Tk7WRVJNMVQfe5b8pX6dJnzhKSjnce6VR3sYp6V7jWvt22OWH6H/E16l
	 AquxUtFDg0Nn6AhjzR6ajnwoz0jkCiiDuwwGo3Clz0G45T+UEla3bAIgMJdrEXB2HKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hfvwuao+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEBB606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 09:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hfvwuao+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso16828955e9.0
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 01:12:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757959; cv=none;
        d=google.com; s=arc-20260327;
        b=SK2/OaX1hp1WixyB6DW/d9YhCy66kRx/sWUevn6dcYNaMJ5+aiTV87r0pP1TsKfjKD
         feZO9b0Gr69YnR0R73p5FwMA2tMQAP2COFIJqJhGYcokfCUjcS2jo7aIPNAIYKD6ZKc3
         tVk0pb4Txv3s1+lJvxI0p5Uapw3hZQpqwYa2vmawAvUgKM5lljqNL3VjKTJiFa6jOvdD
         hDsjQDePYiC3cm6lOTp7XEaK8GFK70GwTASdtGT0DgX50XBCxxFwumqHbuyBq4mFfTgP
         Fhn8g6gdGDeSXRUl45W8oGHsLsVqs1HbNivj91kXMh+cmBqbdsNzdDbUW1DOXeid3SrB
         s1Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        fh=dfvPRi+t5KvUF1qpgNVmacxvd83mvku6fE8K+/2kbH8=;
        b=pbAx832hT+ED9aNEmDP8RWN9zru6U8Gmi2UpEWYhfgZ3X5vdfy1wbS7GMUcNHVNvF9
         pcAYxKRy63mP+8cqX0g7/Y1hcLxSudAVyE7dcDdjCFl+Z+PfnxoQFO2dluKHRddVriM9
         TJZRDEbqShCq3NVAQ8iietSIuh19EUrUloe4IDwlR7XmEzaYyAt1Mha9ib/FyhUGYBsv
         sC5zCgz75spyngTj+NP35NZ3sW2vzKGMJgkMmK8ulWOEjvfsAINqK1zutNlj7zSEjY+Y
         AOdvS/tIsax58VCAenPN4eerZW6jc/ZXM2SmK55F4C5yFIc5iJZolcK006JHynBWt7zS
         ilmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757959; x=1798362759; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        b=Hfvwuao+PGx4yvPDTGXO46DqsshJ48pB8HuqOsmw+hW7jo5Nu7Fsb6bsqXm8k9sdjP
         qUI13attR6bD/YKPmV1q5gYoki4ViG8LoKU/7gG5L59NsVaLKa9mpZtPWFowBryB8tQH
         cOikUPYjRg8/4SbI87oX6IHJPQOu75cpVFe/0vGEe6qcKPklk0Khthu9BNwheImIhCyT
         fFg7dgGwGfDdXxfwtqdqy+cQ8SyEkBLQxcLPYwrWns0XOiRJ1Bxh2z0fqgJ8LOxbCuXG
         MQqx6rqrsthJD3KzNjH0RmUz+6FjQYShfwjtdE9WTvhAIMXFdGFXdQ7bTkxA5U6Ko0Q2
         1XqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757959; x=1798362759;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vt9W5DA0GNKcB3PUE3VRIie/f/RUpjYe/ujLbhJIADg=;
        b=w1Il3JRH+NZ23ioDssHRWfynBzRJwFvsmkQQZVpcHtNKxhhemi7oKHL1PbCniOyHYW
         qAAmsJTQ2NSxegt5S5aHT6rgUzTWcT5v1AbAUru39OFX2r2jWzxwvaQMXMYrrMomgPPS
         fQKWtlzTPe9VhlmzJY1WhBC2lnpTKMzI4MTKvoxMJEH2zTzc6bK/XFUpzNab83wdwJLo
         a7b2oopwpXbYAFSIbCqkbPhV3TjZAhk8LOme0Aj87G5ce7zO2Mw0jr+fxc9YDjJhT65V
         sl3yTuGEPV6ZRII+svyXdQzmWs21LmPnERxVpmuqCi5JpROqQVQpbgp8Z66ithtvI4Nm
         xMtw==
X-Gm-Message-State: AB4q+uEh2M5zYv3fo/C58LZqKQZAicpPGwBONzcQId2woU4fnxMmX7A8
	9GJXqKpTmH4jCMVB0lX//NAn5aTv8xgJRqBt2+iDI+77d9SLnU1ALK6dbmklSWfRxXhxvmCyFKy
	iwOx523MvAVmYiVP8ChIV5hJlZEm8bz0=
X-Gm-Gg: AZFdTZd+BKTTB94SJW8J0oEoyEuXFFeyDMuFWqp8X5PAMM6HPZ+WNt+dhjxAAU/9dj4
	eyJlnoF+KnyF+Pp8YSIvC+Pm2DjQ4kNyUpRGBSY9+kSlWrOqP/3fTK9Fi/mY+fEaRTjLkE/cZsL
	azJ7agNVwycai49CbYWWUS830Ur3J2Y5ZrldjBfw5bAbT2a+XAy3GhssILZ9mVD1hl/s+IJMlPm
	NzvsOId+UEPncKK4bBwJFR1g46kuyjE00MKw81qClRb4LPpRWzNhJt21xesoOWAviFCAVRHOCR5
	rPsUNx2Rwy3Q89reqbp/XyhfdAdh2sLYfstPJW2QEl+gGji/9QTCJKPGa3McKO+kOOAMpEh3hg1
	bU3kt35Go6Xv0KbjWMAAwDK5RyPM7ecyRL/QcBV7Gl7jTMDdBI836zsfHf4jG
X-Received: by 2002:a05:600c:3509:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdb25860bemr67843595e9.14.1797757958672; Sun, 20 Dec 2026
 01:12:38 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179775657898.1401462.14078411280509014962@gmail.com> <sashiko-outbox-280192@kernel.org>
In-Reply-To: <sashiko-outbox-280192@kernel.org>
From: Kaixuan Li <kaixuanli0131@gmail.com>
Date: Sun, 20 Dec 2026 17:12:27 +0800
X-Gm-Features: Aa3M54q0-JNpOmZDH0fnc1PyA8hXN2lJOWLRf9tl9DJPZ3QolplF1CDjYKa2dNg
Message-ID: <CAGVefVXHAeg_9hCMs5MfLG4EmbZDW14XJiMAHw=BP-WU6gDKFQ@mail.gmail.com>
Subject: Re: [PATCH v2] HID: asus: check drvdata->input in asus_raw_event()
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"

Thanks, both points are right. I will fix both in v3
by returning from inside each branch.
