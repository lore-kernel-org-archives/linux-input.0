Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105505;
	b=igWcc2dUbMmKs77z6LuUror5LS751+0eccQIM/dnfRhFZ5hgqzSrRlHBhSRJwA9L/ReD
	 uM8Yu3SQfI4LAROONLUiDh/dxwarFHZWhFuZHfALpoLjUsAbpMTlwfhon0TpSDf6N45tW
	 2TLJmXz2cIYQCDiBFC2xbZVdJZfqzn7gyEgMCxp6wfKB8HNluZ4VZkKCYl/ZCDxJPPnUs
	 xeG6JxMfD9h/EB+ymSGjyjzP6UNL4oLcJpSyNzc7rUXAS90MpLlfj9wAwXLHtH8KQonS3
	 dlNoghBLnRbBxHaiVkihVllm8W9Af105XoPp3PnhP6Vao9sWfv3pVlcGNetVqjWB2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Fj1ketP8RQ4KqEH1vAUNcD28ds+TzNGDqNfBgHIYMno=;
	b=sBhdn3Bbnm9lO6y3vRqJ+5JKngWRVChQdA2VHV1APOY26svvt5HtmZzUyMnsoZA04OIy
	 CTBx3ZqfS1mkvpacvsndzgTC6wGtGGs+5tjJOLAsT6+M6B1LcmODz43U+QylbaCVXvtVq
	 MXL/vVEkgW2TWQCHgrgcVR1q1AvkBAuy7XCrQ2gryOpoUNkbScWMBgv6n0Et0/j+s4C0b
	 Rn4dh9DAOZFPTP6+1PuoPDmk43F0gLeZEQFpghm264PS2LqwDklaJi8w5x4DqLpvQ3pSJ
	 VmcJvz9NpFpznB80l9ybaz3tu/8a8Hq3S981d+eMXGtPlBUrUp/VxY0jdlGdor91Ing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5VD55D9;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2386D606A32C
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 06:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2386D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5VD55D9
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so19701822eec.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105504; x=1796710304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fj1ketP8RQ4KqEH1vAUNcD28ds+TzNGDqNfBgHIYMno=;
        b=S5VD55D9SZxXv0ptvuL+wGMlrlFP7Tb2x0MR5ppr25jnAWy+avkHIX2n2NFQaAF2/2
         9QC8yJ7EzPRu3KjZLdtVwCaoxkrKvvvPHqEzJziOe4nIznhOcq5a5zxbtMcJBE9LQ4C7
         ghD7fwKAVi3Wt5daQoCSanWFU1WoHLwBrMioft0DbH8e74B/jFulItfO1KL054zHGfs8
         KyG/KXkraW6SohkDtqxMxxtXlY7Cr3QGzWF3vv31Qkj0a25EFLXvG5H4h14g1gh7EXh5
         LUY6JcdL0TQbXMkKEMKvQcr13Q/m8lrHNqrzoC6QNUic5a6SlXX+r7wbvrxuuQQoyRgW
         B2ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105504; x=1796710304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj1ketP8RQ4KqEH1vAUNcD28ds+TzNGDqNfBgHIYMno=;
        b=tBKiO/cXqRuRcpDRl7j2WHdTnUeN6VIKadLrE+sOFlLfQdK5rKhmysAzZ3Gaij1Prk
         ofoxlUmOTG0Q3Ryb97XW8N8pG2n8KEK2mQrv0/1jv8jT6Qx2580DIaW03wbb5m6lI2y5
         G2qGkv/m/nyCHb82Ei64q4z2NmKBHmbWYBSaS7tQtUWOnDJ8QpOaku3ETv1jYcwtJ/PC
         G6yoFyauMrYFyAiMMD/Ds2HmFdVVQHEtr3Rgq9b7Pzra8q1za4jZpJKDrZ5PS8+NBJ0C
         cyp4GzUk2KPTOHrw67pK587jb/3Ml/NDmjNV06DzcOjrnAxlPRt0gRTHZ1rIH696TW4t
         fLlQ==
X-Gm-Message-State: APuU4Z+7OqzVy4yDAjJksRCo/A+osVKkfIYaeK/08jRuObnlG/fo/87C
	hwHVvOyvcO5lXaHbUv9qsXIe8ZTpRGOdcZDndrAu3SaTWvbiY189Kvg+K6MUbQ==
X-Gm-Gg: AZFdTZeaHiNS3myBxkR4D7E/duc0G7CjT5CrQmD+eMYhPyXQ++j3bvdBSd3nnr1LkbW
	+mkeRBCRjZtumCLg76MjxX57CWDwyQvI0uRXNjVM5o2kfm6UgwSoh3wziLEgjuNiHcB5rNnlOba
	9iw7SV/hnUp/ci5lGu/fbwNkSa9Bx5+ugcN2SsuSCkO3ULbVQMpt1U62jytlKFJd/e4GcHpc+pv
	hGJajm3d+QIT3wQwjiaCWJg5UaF5gk0Gkwq4nQ4KDWYBBWPJXs6r8W+p375C5YI/KhMSLwNSo6O
	E3trb5V5QEe+ORFiZEz2D64cFdVre5DxUJ8Mxog/HZWTMvHTHetQ6dZ+AMRA00LRVKKYPfhpRw6
	ZeJUBn1rO4Nx1D3lW3zlDQqGtowMkliRrlYdCetf0L8sr9rxckQhbtMhJg9zyJu8NEtxBOpt+jo
	Ox6gFPxecIJw5FHt2JeWgChaibre2grkQGqd7vheqQERjc6Qx2buQrFxk4kzX249w7OuXrzk7C8
	siw2IbUm/YMiCjTtiWMNrP7sP9cyzFvmltJ2MPi2ijZQi6UCCeX8MR9j2giIj2FPhGZBwvN+0oJ
	4Abv3B754h5rvA1OT74xvCbTJOxvlpZH7JCWaueoJCLkcdru76ocbG2C/7uOavHMcVGOHg==
X-Received: by 2002:a05:7300:d941:b0:385:4b9:18e9 with SMTP id 5a478bee46e88-3856f94f874mr37869987eec.18.1796105504238;
        Mon, 30 Nov 2026 22:11:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm47411278eec.2.2026.11.30.22.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:11:43 -0800 (PST)
Date: Mon, 30 Nov 2026 22:11:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH v2] Input: bma150 - Fix runtime PM usage count leak in
 open
Message-ID: <aw5lFJQWxOEiuQyp@google.com>
References: <20261201-s2p-c10-v2-1-7345a0bb3aff@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-c10-v2-1-7345a0bb3aff@mbzuai.ac.ae>

On Tue, Dec 01, 2026 at 02:29:00AM +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> pm_runtime_get_sync() keeps the usage count raised even when it fails,
> and bma150_open() returns on that error without dropping it. The same
> happens when bma150_set_mode() fails. The input core does not call
> close() after a failed open(), so every failed open leaks one count.
> 
> Use pm_runtime_resume_and_get(), which drops the count when it fails,
> and put the reference when setting the mode fails.
> 
> Fixes: c17ca3f5a2c9 ("Input: add driver for Bosch Sensortec's BMA150 accelerometer")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Applied, thank you.

-- 
Dmitry
