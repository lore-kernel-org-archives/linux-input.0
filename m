Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798426503;
	b=ftY9wDhelmopIruB60F36zvrzvGAfOt/w1UPZ2La5/dKOsxDrDdTojQQ8+Y3OCKFZiCa
	 jqrNj2Uc0RbAG5TYBQ7w7BQlOyE4RElLCV5beJJQsYvOCDBr64sT0kqhtUI51kB/dcEsQ
	 zAaMeJl91I1LTUaptn8SRWgnnT7UCVXhLDABOuzhrMFVMfSXN+zePdcfnqIgBMvpyEBNZ
	 nXCNOdaEfP87Fhe1Y/qf3CLLm/adIZq5gXtaIPDl/leFx8gYjtLYUPOyqmh/rBcU4SSmt
	 MKVMpRbYoXz/LlW6cM5A9871IAQOxcY9bXXfXaXlY/OQbLJfnQ7IiRqhWPphqJXN/DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
	b=CajT/AVOkSwTQmnzWEqipcbUFJbUBTmA1eLOCdKFDHU4ryQe0emGfho1oJsNHLe420jT
	 JmwjQo9ebHKEAgkRBTLx5ByOfYMfSTWhKLHsovMMtgFuCtV813hcwMj8n/NpLyVbfkSzP
	 AaxJOjJvOWxfJN+EwhbwBCbB+idnQrzPEGvim7ThvOPbIqIcCFpURfHT9iQNT+QFwE66o
	 oCDBnmVsEzvARC/LBGDWK7CHicuGRYEHSTPzFSji2QYVYV6VYJM6+v7y8OMInvQqD3m9w
	 v+DpzUkIHtVTwj3oClq7+DQ3e6zib5R13zZeDLL0aJb2mBYmXgDh+aYVY3SSbKbYA6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKTQ5se;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3959F606A682
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 02:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3959F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSKTQ5se
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68253fd60b0so602462d50.2
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:55:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798426502; cv=none;
        d=google.com; s=arc-20260327;
        b=hjOze/XYr/uZixZwAkWAiaW7UmAfwDcC61RtQDI7j++QZdVUcv92Nh/kFkBUr9dTjY
         m7QXZYEClytApsP9VCDuy6Ucoh7XPUxVXS75HvkLtDIwUAGvQFznAHS2nUQV1hPDOV/N
         iloR5vmpnw9txeO9NbC8PKsSn9StI+ZTvztgfXtHxom995lRZ6v1uB5v+lFLoMs/0oar
         VjFSmehOl6Xyo2vJRygcjmeoZK4CJKcYmyIeV0fkoy1q//VGy52qUFb4qYMiiIIUQpcR
         CWvwHj61eIkZU9aH8QjUgJbUb31fw+zkMGC1AKiPAwVeodNKgeywNrqJZ0pOrJnpPe7s
         cy9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        fh=aU9qPfDfLJEZlDqh1q6n6WY/02+PfIDt4/JLaGomBu8=;
        b=Sx9/gYMmgrFR2eACo9x3FcEUCfMAOMF0YVM47gWXPlx5qwe4740A35U3goe56yWAMa
         J6RUlnQY0yC3joN7TwtplJi3iGJjgL4Y5B54WD9VDRpmMw4E76BlnKcDnWdITP8GEtKE
         GdhgPESeHA5eYhxwq19mmkbISbLhMt/pwyhtX47ylB+4j2KVFFTGBDQ4TGAobBJ9vyd+
         T68hms7JOuGzrpJvxC3bbyu2TVterPTrhSNhYx+IBUr4Pv7F/O+Okyp7/mFw4LSQ6YQo
         BboIq9nPf1dE2v4abbBo14A7jOWMu7S5PeQIjoubc494H9XGYk3PW5rtcqTzf2zbjxG5
         mGPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798426502; x=1799031302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=ZSKTQ5sedJDLBDgVHGfd1qdDGkIDsIHfiRwAm7+hqT9Hl0bXi0XxfQmyXvUMmvfYB4
         zmLqyLqIK1S7/lmNeqhJSGmcmBf+X4t4YbauxYkWz0fFuHEEKUnC1Z/HPU3xFfhn8aER
         x9Ff+dusVgZKdBgan5U6hFr7ovdw9w19Y5R5w59Dw4+W0Y/65fDYcwLi8cz4gQc4hK+x
         B9NQaJX8TekIPErtRSNNtgAkewJ+DMwe/MeqK2Ik/0SWvZsRkHx1S6PFOGMu/WtcVCGd
         i7PcZ7GfAYMTHsvGg7+3aQlT5x1j/BAzQ3KrDee5enA5Qn37Gr4Zqj+MAVa5JZtNVqG5
         SbQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426502; x=1799031302;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nLjGKrQLhL+dQk+7vdQKRgYxm6Ul2WTJAodf35vPMgM=;
        b=bq05B25Y4WslqvHRR27i/p1C0CpM6eF6QmZ3KM4ttOAMDdsrA7BEsnycQC+yTWufRP
         D/DoytP8O/vkVidyHKvgVUcPsJpjrNE4d1fCK1A+rmPi7XGR7PQJPuTqTXI3pAJUIAtl
         vQJ4gtX/7+zydyf6rvYBP0/uPJrbanJC5sHHOlpVyHn/8DyeRv+P/rGWSjYu/zfbknXA
         TTZBDK/5pCR+naQlo6HEQOL8fENXSyBDKVoL+/fSMnUkQLxSuArSoaLrX/V2hS/6/VHM
         emOnpiqZuJGj8CxhHSryCL4lT6wAdEWKCMtxXDfVqGEQcEb83lnox/3lCQLHT/MBWD8U
         JO+Q==
X-Gm-Message-State: AB4q+uFkxdeRoF6fDcYyPOLVkJ7O2MUNVIQCAstwXeila9dmzn/q15b4
	lgVRlouACVn0JKnQ+Ri8Y0NMTa21ISP4FPCG+swvheJOzZdnfci+5TG/ZKLyVR6qwRzrvVsyyiv
	mK8J/zlknBZ84cAbHf5zqEurmCQF+NV4=
X-Gm-Gg: AZFdTZdtURG3diE2dWzXXJeV2CSzpmW1n2N0q7GhU7OxZIqe8bxp3n6l+JY7RPglJ4h
	Ri/e+XKzuHH9nXveuTxcnefSfrx7XXKdb7k2gIhFZknPYIIPoyfZfQ7GORFzveh7GYH6FMEa44c
	X5m9dTBAXXJTZ7HB5t3W9k6PHjUydkhUfzgVHXu6np48uUUalScspAfQSQrw/JBK5UIoIMiPkhr
	tlvy0XxBL0H/NKQjPZ6l6J25tyc50vG7VPRVAFnTpGWnxwWe8pfiblxRd/8aMN8CZKlBGkVbwCi
	rF2OZ/WZ9PYOo70MikiXQmvnSS2c0evSOhEhSAzppIN/9xlpiKzRwxMl9mxRnyiJhseOKGShZMI
	9H2PzDMt8XUHdV5SEKNTSIro4fiqxIcJ2tlO+8rOKk7t4fNFbhKeeDHMH+3U=
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id
 956f58d0204a3-6820eb5de78mr5943385d50.78.1798426502245; Sun, 27 Dec 2026
 18:55:02 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Zhenao Chen <huocaijiasuo@gmail.com>
Date: Mon, 28 Dec 2026 10:54:51 +0800
X-Gm-Features: Aa3M54qU_JCNdJpzzVh9_YCTzRzPp89Jef2WqP4d09kG6Bb79GTzq21YBI4K2wQ
Message-ID: <CABY3jGaaoJ9jm=qvyiqyOdJyfBuvzzKrHuR=Wnzn6Xo6V+2S_w@mail.gmail.com>
Subject: [PATCH v2] Input: hideep - fix sysfs attribute permissions
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The version and product_id sysfs attributes only provide a show
callback, but they are declared with mode 0664, so they appear
writable even though there is no store callback behind them.
Declare them with mode 0444 to match their read-only nature.

The update_fw attribute only provides a store callback, but it is
also declared with mode 0664. Declare it with mode 0200 so that it
is write-only for the owner and not group-writable.

Signed-off-by: Zhenao Chen <huocaijiasuo@gmail.com>
---
Changes in v2:
- Also change update_fw from 0664 to 0200, as suggested by Dmitry.
- Resend in plain text; v1 was line-wrapped and did not reach
  linux-input@vger.kernel.org.

 drivers/input/touchscreen/hideep.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/input/touchscreen/hideep.c
b/drivers/input/touchscreen/hideep.c
index 9384657..7a7f64e 100644
--- a/drivers/input/touchscreen/hideep.c
+++ b/drivers/input/touchscreen/hideep.c
@@ -934,9 +934,9 @@ static ssize_t hideep_product_id_show(struct device *dev,
  return sysfs_emit(buf, "%04x\n", be16_to_cpu(ts->dwz_info.product_id));
 }

-static DEVICE_ATTR(version, 0664, hideep_fw_version_show, NULL);
-static DEVICE_ATTR(product_id, 0664, hideep_product_id_show, NULL);
-static DEVICE_ATTR(update_fw, 0664, NULL, hideep_update_fw);
+static DEVICE_ATTR(version, 0444, hideep_fw_version_show, NULL);
+static DEVICE_ATTR(product_id, 0444, hideep_product_id_show, NULL);
+static DEVICE_ATTR(update_fw, 0200, NULL, hideep_update_fw);

 static struct attribute *hideep_ts_attrs[] = {
  &dev_attr_version.attr,
-- 
2.43.0
