Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303639;
	b=gRHV0OMgXVwPOg2wn0ZwTj/Uik3aNMs9/UlXrx5+yNkbu2CgbtER7Lsfy7u4Xu/7hGLW
	 5lgePa63fDsTvIM0oeVXcd445kY+BPXieBhfaErrzkEk4677xdoCEDW5ZPSJDp6AM5UEc
	 vlR4kZIeUx0R29b1jhexJARmXsiQdjadg10NGJpi/X23dbE2KXnfoOxlutbSB4FOzU9Mo
	 I9MUZWIZfHt9b4NOMYFQJb+DI5qCMYByj19P6qEzv03mB7tEcITsCQ1LxIgFqdzqmsVPO
	 LnzprIaii57fSH8bMgVhG4OrvMHRBAGXkWp1YhfaKA7qm01JEsN6MFG+DelbCWpI/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
	b=aeJNi9lobr+5p1HG4DiTsmDbxm29EhmaD56Z+NertnMuRF2ID3jVFpzxjKsK8GoJaGkL
	 0Xh7WrfXwuR1gCULRzNTPcjfzQPmZJTs+0vQQ2W7SJ2TvLKmNvjY41aC1Eao/IaQ048ZH
	 2aKZsulNJppRa60GeSlbaXTxW+3QU9BboDHIXF+n2FrvzAgkg0VMyYe0SRIDGJvcvJGX8
	 u+YE6y7q5ZVsVDc55F6an76WEmrzpEiVqWlkQnXz4jG7m2FFAvFkWY/iqUNDWzJoZJrnL
	 VqZ2FFWbEEiXxEkCIzg5JRVenfaX7sE9UgsDCxloebhohPMq/dHSc5keu1ffQoBYeYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FA1606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 16:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hgRYUPJo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso3094500eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 08:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303638; x=1798908438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=hgRYUPJoAdl/p3RtB2tJ/h1/+HjBy/jAngw3CIaGg4QhLgjPW8phqvHYhnZi23mBiL
         y9ibtO3SW2Jifp4njqOnqs6fwbpLCgjkDybrA+4Mu3DkfzIBhyU/M1Hh9XaKSU9qAEMJ
         Wc427+97EF7dZ4sNrDr5Ub58vPDAJguXNRrD4yZzbR3ntoR9rxGpaEGK595NW2vwGIcF
         8KnEAlC0xrXNRTBn3fHUCn9hi2J0A+SRm6C+JOyu/KccjjTfIPGNjfDzXHoufOiGsbRj
         xsjEBzOuXawDlxnBj4GAW8bFFxAcESxV+35av4MN5PSUmA4JCRWb7eDhPc3KDTDIRktW
         XoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303638; x=1798908438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgvOy5AT5skBI7rtvISpfJawIRAeZPMfNkYKsVZReOs=;
        b=dzWNY9gC87wx5l4y8R8NcHgHqpVGjHHRfeFM07aVPIPwaklBjWdeixUFsKqMr+dSbr
         piBEeIvyszOXdnaoHYat3pXzidgUHOLwcXEOKv10kGZUFVZ+0auk8BPukTJOLqqQaFD/
         98MMHOaJjnjpw3eK5xurU48i344PZN5K2No462qTH9Ux0Una7yRkbX1G0ToYYrTG3RZ+
         fROFulPm43dBpX1Q43zTBAn9v//nAzi/2S8gwm2g4Uv8DZmGPeJBqkaxw7mWwYrIx2U+
         TDSniG+EQXTSKe6R6oAXy/r9tQ/hcWeUAucq8l2EV0y/9bUlzLUlrMgcqQqGTzWfffvY
         MRmg==
X-Gm-Message-State: AB4q+uEhrUO9kxqewZAAaTaAgxpKEMenBr14GMYSQKSt3/p+8wp/7ygp
	GFLPRcCWBhg2sh8Mmq+ZossQmS47zslgMpaAlQkIHXVO1pH76QZzdJYSqpP10w==
X-Gm-Gg: AZFdTZcGZZ0QUno1OQ9ZgfiXFvsMCjjv9huqxbcbDFr2EWI+WXQU96P8qOC+1rvlOMP
	x0Hb22e0hry8Xd0RUmRbTJod1c5ajGIX6f82jyYcFGq4I3c3NZrXFZ5AVOPMJ2Kaspr1FKed4Zb
	mgZJ+QIJ7u8+hGooUEcR3BFpKExvpPUhaku8olWzWeWznrcWSmA/rkuZDcXoJ+di/mBVzNTFFZ/
	ydT+1AieukpCeL7ZKwLLJsN+EnpL9bOhO2W5aQ6UKwnijSXr/WXns8NLFzXX1OMElVwW7gW3B+C
	GXUjOUCaj6SJLJeHyvK5irSiOkdR8DAUdAdCzWQdN10NRo99BIbHzP7InwKjWkTs9XEcC5JbE9K
	jS9+jy8R86bNDO1qBdLhhDJleJf4HNK5IiiOn8PH05+8hW+cO94MNsW6LYrCcwmoFXbT3vcKlEJ
	o7F5Y+poBkwLHv+3HyUGWCh+YA10nuy73JhlWZeNnA0ef5zWAStwxAuXNQLYszvobPmaxYL1aOV
	YxLGDtponaRPPbVd3BlM/sytOVWTrTEDw0FfoD+z0IvPZh7bowMfCtLzCo3P/VTztPiDnJROVLK
	9+RdQqGLzb4dNcDEaMsBeyGb8Z9DoWZitCfxD8K69l1NMw==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr23215454eec.27.1798303637895;
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm36270713eec.25.2026.12.26.08.47.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:47:17 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] HID: sensor-hub: validate report size in sensor_hub_raw_event()
Date: Sat, 26 Dec 2026 23:47:11 +0700
Message-Id: <20261226164711.1326572-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sensor_hub_raw_event() advances ptr across report fields using the
descriptor-computed size sz = (report_size * report_count) / 8 and
passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
without checking that enough bytes remain in raw_data. A short HID input
report therefore causes an out-of-bounds read past raw_data + size.

Compute the total expected payload length across all fields before
entering the processing loop and return early if the received report is
shorter, avoiding both out-of-bounds reads and partial updates to
callback or hsdev->pending state.

Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Validate the total expected report length upfront before taking the
  spinlock or invoking any callbacks, avoiding partial data_fifo or
  hsdev->pending state updates on truncated multi-field reports.

 drivers/hid/hid-sensor-hub.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index f3592df1a8db..329f2b03623f 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -545,6 +545,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	int i;
 	u8 *ptr;
 	int sz;
+	u64 expected = 0;
 	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
 	unsigned long flags;
 	struct hid_sensor_hub_callbacks *callback = NULL;
@@ -560,9 +561,20 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
 	if (report->type != HID_INPUT_REPORT)
 		return 1;
 
+	if (size <= 0)
+		return 1;
+
 	ptr = raw_data;
-	if (report->id)
+	if (report->id) {
 		ptr++; /* Skip report id */
+		expected++;
+	}
+
+	for (i = 0; i < report->maxfield; ++i)
+		expected += (u64)report->field[i]->report_size *
+			    report->field[i]->report_count / 8;
+	if (expected > size)
+		return 1;
 
 	spin_lock_irqsave(&pdata->lock, flags);
 
-- 
2.25.1

