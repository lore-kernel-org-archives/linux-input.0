Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305837;
	b=shhHN7SQKWZRetC6qwqQ8ja7gdJMFE8sWW3delxW6S/oAfxuxkwnJ1u+86yQeXtwg6dp
	 iz5249gSNA6JbA+FTXBruDzOdAtWST7RzKPJy3s+Q6ef4xg4UDYlXshSmeDveAonysslP
	 S5dx4zks7q18lg9Y1b5HNrYnCJMTcStpQYWfJ3LEAX1PPd9R4L8DCBkIUd+JPTCdqhrs1
	 wZPTcOiNH7L0vvLN5Y3xEsDj9SN6AXCsdB7oC2SWCBRR1o6yxScNDS7HgSqGIk3jsZs3m
	 rvEGqhvWcshaosERkXWv07NdZA5N5EPfHhh9aiPSMd3mfzED2jP8ORzw9UyvOv74jZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
	b=p5sSUT/ggeqo2hV7g1bzT17pMF0XtHJ4VI4ZD/RDJDm5rz612u00WJuCLI1gTyL+iTGb
	 FDBC5BNQgJybGuUmuGOX7N4m5P9n1gyMkCiK8K9P+4o0772OpRhRqu0vsnuQV3foWL6OV
	 6Hc6NbpFZcmg+mbEzHX+jbNUFXhVoj3W8otGL0M7iqZlNWggaKIWjvMUigFsnjrgiXeT9
	 XqW2YZUqB4GyZLginAijcwFlvq5+VSo4VoEAdHw4OfQ8Y/rqJi10rT5Tracd/cAaCbsiX
	 S3qelplS09SkP0UNCeO8RYTGPv5xVgyNxkotr4koVix0k8AMPG7yjGbypnQZt8vhR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxfbZjp0;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C7F606A31F
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxfbZjp0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1825641a12.2
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 09:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305836; x=1798910636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
        b=xxfbZjp0fRgFOWvBZ1T4rBiYbtCGZI83Yd3BF+OGJGhZq8L+7nxSPtPkviBX1+u1/0
         N1UI1d1IgRZ7Zdr73oSYbg5ZMBEY4t3lOOwTN69K1NpkD4UDMT8a78eX9+ZC4BWIgt0Y
         JAgjqaeMU2S8c2kLhfxaJpgw2SfTiMoTDVebgno5j/ZyIf15/JxuZ4Wqb9O1CgnTe81/
         KpRsZctZ8b/SjAV5CHx41cWZ5TFHD+jRxQz39+zi6ZqlpTy6XVloACsh6UDybNIlRU7l
         q8wpHq91HcCYoyj8zSkRh1UyerZuaTetRceyTO+U+1xYMO5+wCXHyF7BFoRXsKLvLT0g
         Uwvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305836; x=1798910636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=agAGisU+o9HFiG4wxf+w6B3/0lro14k5/dRIw8h0jhY=;
        b=dLCRj/+yx0DP3R2t+lrTC3qXI8l2MH0UcQ/tVc5bZB8FAdao+B0Pzgy+vXewRZrOZg
         sRPffMDNXGn3GYKHmJL/LCwEXP03DKic7jodq6KZ5+sRG7A4X6uKrlwoHLxt1gOlR+yX
         Sh1M8L/l8X3M5rwA3iBPf27tD8xhBAM3SzpVbDPNNlIukxYSwbJbcOTvvz/7uxvW5PjJ
         AaEae0InqMH9AAbPooaa8bpLDVZW1wzq9y0SJT1iQYfD8gynT7l9Ii0tfLADIaQSoQJX
         HehAzqve+RUy50i2kB+OmFb9njQd+EAMb381hwxpFvcLV6kWBE54CLMax9RWYmZ+uUvp
         dqbA==
X-Gm-Message-State: AB4q+uGTHqH72HGOjdoIAbZu/Ke5Ij3stkI4sG1Prs3i+g9ZoC6bOTJW
	8Gj+qv3eNvoK0nY9mKn9tBpu6AJ/nU1HAkL8M6s7/ovODV4OtK/v7emf
X-Gm-Gg: AZFdTZcy4Owi/U+1GWcm1wtSEMdX0foprx6q1OHg8PjNFKO3XkDo0InWNF5Llp0JD0j
	SKhPHQoFhX27SI/0VhijuSb4jomZX9qqAH6arFSRTHXwyv6Ry3aYuP7Dga1KDLLrewZMzv2YOh+
	DTMV6jo2mq7TZLdhHSWz6Df5tZSibuHXuuIUBBsQqpRcy9ibXDGC8Hj4ekFgCqkSR3NkxR00afg
	6c2nyPtmlq305g8dqillQso5EF+U+IgCNHi8iELjlkTtafEqt3zYcJso90CbM0R1MEJrMQK5VXM
	As4HoTu2KUp89tYvH967Tuz7/7ggciaLJhKPrOrIdhQTGat2uFoqBHEBRquhY6UK2Rk3FwLgBxw
	jm1yhjbvo5OnSMvbtlNkB9IObcoW/1YvlYkrn1G4ClfCuAlnvgzEPqsgpfBiP8vc7tds20JbaXq
	HzQ3LzUaqFO11Z+1gFn/FKZjnG63H7PIxSOvIeHgER3m6ycDHLqWnlK0Sp3p/N5ps9tx6Tyb8FB
	94lhAejuboYNPsdKeT1dtl0czH2JFw9k84K0t4JWj8qccI8Bs6E5sbgR5XPUkQUx7CwTlx3p1Yj
	9VwnrE/p2/zla3LlHRwefOoeJiTSC2WdBtW39fvRip+AYHK+JjubTbtG04ZYWnqH+ZM74wQjKjZ
	poQZczks4VNTvprXgndVrIZ0Ad5IXPcrsJYnLW8k7RMUSDHcg+A==
X-Received: by 2002:a05:6a21:8b0a:b0:42f:b585:c6d1 with SMTP id adf61e73a8af0-430dd41a982mr13841191637.36.1798305835815;
        Sat, 26 Dec 2026 09:23:55 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm17434765a12.19.2026.12.26.09.23.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:23:55 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: derekjohn.clark@gmail.com,
	jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hid-msi: Use str_true_false() helper
Date: Sat, 26 Dec 2026 22:53:27 +0530
Message-ID: <20261226172347.4747-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261012154537.42113-1-sinha.aryan03@gmail.com>
References: <20261012154537.42113-1-sinha.aryan03@gmail.com>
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

Hi Derek, Jiri, Benjamin,

Gentle ping on this small cleanup. By mistake I had sent the same patch again
on 16th October, please ignore that one and check this one only.

It is still applying fine on next-20261221. Derek, I saw your v5 series is
also changing this file, so if you want I can rebase it on top of that once
it is merged.

Thanks,
Aryan
