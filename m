Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938612;
	b=ObKbY8Heykz0dXdHqxA9tvozTnRU8C/rpCwXC6W4BaTJ4BboL+s/PFcPdy0qtiypWo06
	 ruvWfZdQEdkb1vPNLBTGRO7bfmipfdQrzYGTUyv3iLKUllUt/VXxDAqPhv4thk24sZxK2
	 5jpX9XIoVG1s5/JyEaUUf1OZpwVHnbIigLZJJ8gQ/kD0U53w7XrDdN5RZE/2riYWsCQCB
	 uR6rlGoaj8IdaDNucQOlhBJ99bn0Bqw3XzCdQ5ydmWMqlNB4kqNtds6Qx5NrylpYfQwyW
	 B50yputrtSJP0smsnHUY4Yk6wSqT4qp3OsvYdWZIL1uI806qCeFXieJbY9LRZU7xOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
	b=nDBG445z/qmuQrY70YYo8Pjwu9Ziakmnu30KTHkMqnwlHkgKuImmRQtMTv8MICB71XDl
	 om73OsCS8ynky1UKKNupS7DwM7JAbI3sl7gXZM268lK4K8UCkF0nnIsKkKbI4FeJ4bs8j
	 HemMcAVzc+j2qhyNIRRKrjuS3IZXSukvgTANYBuzWyqkjzkf8SPHGS7oZv0GezV7GkE2k
	 rUWe8ulfQEsWHCR0D/Ph6yBSPUMXtokJflOInhjQprRd8geeVaIr04HsroE3KcmGS448W
	 JGhsFRKxnOG18ZZJH+4FPjNHyAL2lQ5ogE8exDJVX6YTTra//lrQre9y9jMKy66705Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O4tAkInl;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805E2606A327
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 21:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 805E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O4tAkInl
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so402782eec.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 13:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796938611; x=1797543411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=O4tAkInlFF2MiEFziuSaD3XYQn8POgCvJorY7JkHhcOLL/3z1EsJErHLV34Exn3xdv
         NZz55VdiwX8366Tq21ZngWmtD0WIiPEdLCNOyqo+0VyNYkXZ/z2fUE/qegKSuTHxkYJp
         6e49m59ilCZO0MVpnCaNEfL8KS/JsrJ+ips9CZeRMwQejt7aIwFlpBPrMnBPP51pcRCv
         i4Zc74FcH4g1ibNYG9BE/EoK2G6+08H0enZNhlr84q1FV9Zb93DQ1717IGs7Puyj+VaG
         BDySpddOudStg/WyDZTG6hsOIJsSH1NhtDIgNXM0PasizIkAV3VS3bMf///dydNkYm/P
         A9tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938611; x=1797543411;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlCZ2CtygHjg9KE5rd8xTMEbEVRKjPX2GZwEWkrCoFo=;
        b=KzdguY9TP3kE8ftraMXzH6A1634Z/ZSey+fcnvqYop551J7TeZM7mgmTfyaOOTu+wc
         NcsdmZGFJbCJhzs9tSPZb36twxEhvwU6hKVbMeLRX5n+n4Mi+Tip0VSH22lL7scejunS
         auG72uNJqwnByuIJsVwYQys7Rx3h3dg8pKLP3F1MCk4g9+AL+41xNROJRbk3YBna9oSw
         m524YcCY4i1B6Fi232caOYcQXYrSYbX0g1Gi3IX9/0N51XAlm8PoVnFJbHlIGHsHdLla
         en64G45vQPUHAIWMq+Ux/8KcPtRip1+yjpBgafLdZgrQNaKix1ynKVOK2+qIXZ2JiJfe
         cAuw==
X-Gm-Message-State: AB4q+uFDJ4RXFTTvCVlJgrtuz89WMIo+KworiyILlhspKpD7uEINKwzs
	1WveJfHf9MYmZN+Pl3n7RFvpPONlwwwS6LLeyY2ArIAIrIGpIkLMdY5Fq5xOnY4L1UQ=
X-Gm-Gg: AZFdTZc5zCgdiD+EfQdc9cIOSeegc8tm/SxQBLtI9xLVHh0O1jlmVbhBCKf1n2Ihd82
	f6/lqLvLnhHa3+z4li0WYky9Ugs/8A7B9QDMmDBiVi6Ou7r59wU7h775XlwhjgLTDoKnMEhzrs1
	Bd6oNiCva7FumriBTPn1dcyg1GAq7vdHlcU8CzOUlX3Uoa2RqVaVndcDGUlq7WIl1Vi/lP0Kn5L
	uLv37HhNpeXiH2aB8dmMQbfDZDVzQi6GxILJ7oQsba3JARoOvnYUql2oGr9N9K1m5eHU9ueJ6xY
	2YWt7BXo+5HRDTmkLPdVsqzXNtqkjTf66HogemHN6xOevfF7oWeKoRB+Cl0jsFEgXGCuDJRzsw2
	ZDkMzcsYXjYT53FShg7M5K/xRwILun5uLoHKJISlezsDG3d82oGN/tycey11zkYTLe+HfUGCpnA
	YulAZewXFNtT4391FxO1peC3wfssTHTEgfozyiRRWiiVZeEeSbqgF4j5CfTI2zy413bkLhYMrTc
	MNRexFaZ07ukiJQ+up7YL0Ri68ZySBzVHwLAZDAWsiXrcysfUEBw+l9PHeQnv0fmPSe8btTaQm2
	KqGjH/W1BXsTg/z3Kq2r2nM/wPTgt1nhlruq9A9UAc9uYjrMBNCu0lxEmL0LeGJoaIZaTO/zeh8
	vGbgLeqGn+P5bMv1pkAMXQhEfyfWTXMMNKbg8nQQq0Yh/1SBq
X-Received: by 2002:a05:7300:220f:b0:369:21a:dcca with SMTP id 5a478bee46e88-389e35bb81dmr427785eec.10.1796938610479;
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46a4941sm373929eec.16.2026.12.10.13.36.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:36:50 -0800 (PST)
Message-ID: <1e6a7324-cd5c-4b04-b1fe-73cf0ec7c0bf@kernel.dk>
Date: Thu, 10 Dec 2026 14:36:49 -0700
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] tty: turn the line discipline read op into a
 read_iter
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org,
 dmitry.torokhov@gmail.com
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-2-7a3d24c4a141@kernel.dk>
 <sashiko-outbox-260591@kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-260591@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:57 AM, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Won't dropping and reacquiring tty->termios_rwsem every 64 bytes cause
> significant lock churn on streaming reads?

Same answer as for v1, that's deliberate. The copy can fault, and a
reader sitting in a page fault with termios_rwsem held holds up anyone
that needs it for writing, and with that the input path too. An
uncontended up_read() and down_read() pair per 64 bytes isn't a concern
for a tty.

> [Severity: Medium]
> Does every normal read completion now call n_tty_check_unthrottle() twice
> back-to-back?

Moved the one in the loop to after the check for the read being done, so
it's only called there now.

> [Severity: High]
> Can a concurrent input flush make old_tail == ldata->read_tail and skip
> n_tty_kick_worker() and n_tty_check_unthrottle()?


That's not new, a blocking read drops termios_rwsem while it waits for
input and compares against the same snapshot, but the copies add another
window for it. I can fix it for v3, though.

> [Severity: Medium]
> Should wait stay queued on tty->read_wait across intermediate
> copy_to_iter() calls?

No, and I messed this up in my v1 review reply. The existing
code takes the reader off the wait queue before any of the copies are
done. In my current tree now, the reader is only put on the wait queue
when it finds no input and has to wait for it, and it's taken off again
after that.

-- 
Jens Axboe
