Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792838;
	b=1TtxtIM+Jn9J3p9ok1b3Zh3re7l9wyx98vfDzQmyaNxwEqanQ4Xu5Sn69mIABuMSDtA0
	 opNbk9K2v7EVXZjGIcfxyAJMM0fItvJlzr+qAUHLXT4jbJ5P+MZkr/xBtl9JIoH5MjmSX
	 HDwHw5l0sM25mauSs6/g/71ZRhJsgzME3kpzt7exZOamEo3YlyvusuR4JpX1PRrCpb3Cm
	 eHvaLP3WDdrJybSU1bq6LGYSpfzxoIIV/ToZPBAuBUdWlrOCKUdT3U0b4g1BW0YIqqrEY
	 iudy73M+826dH+sYg51zqZBBlESDlQGrTTpLcnjx2prnI5h9tvgo3l33yxRC5BTj/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
	b=nNr4SAoGIjOu6IGzUxtUNoOpb+pe3nfQnwFEFqNB2FOnat0Bbp1rH09zA2VSHfzJS39P
	 HzAa9T6bj9iJwZKwPF14veex9g2T2YxMRTV+eK25eNpxOPrzRZw5p0A+S6Ooc8Pt2lLMy
	 OIDka/EKVg9fArvkF4H4ZrBN6dk7a0jU20eF6boIw20Wsv8mgwUCxAnYzOFPFVlcu4m4g
	 rmVOqMtuS8HbWfYCAh7wmioSCdO1J4ODdc/bP7AFlxy5pm9QnuTCPfKDgijyxsYyXh1Rb
	 1adnMj2Fvo/O1sl3DGjOfZEWRfzPnxUgd5lySu0a0CFilLy6fwZw5lvJI4nUlN8i7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E78606A698
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E78606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvDJp1ie
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso16460461eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792837; x=1799397637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=yvDJp1ieQutjAkJLV4LET2m5PlR6VfsklvXOpIM1sL9p5FQynkEbG7Td8CkHOTi1Ay
         4BVv2GQBOxSOeLFsMyMgzMD9xPjFwCxFJMgNge2lGAF+1hR/CaCJ2Dubu63jkk3Q/wwp
         T6uCQYOdGfMCQpiczsaz9S95x6et1PT7EsLqgI9L+po+4A8adzXvbWx908oOAnCVttbA
         WBDimNWTyEkXSe2VPg/JXNwPZqDJeXbGwtMzSEc3bcGkubaOIHiWATSJlBWyHNc7YrYu
         6jArEMesvi3cQry4Of9XvWDWk0XPSctS0X+YVqtQ42SXo5DnV9qz2J5eE6LqK3qOkrY4
         OMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792837; x=1799397637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcNRt6CnF2zP9mP/5z+ydSSnqf2BQHRVrvNR2x+CMjQ=;
        b=EJT0AMDjLoytyNax0O0I/fzm1qP6Fya91BMoO6dDEEgzV5rPcAs61tA0GPAAHzJeG/
         DIK8KCSBfdfo4ygUjL52LdwKpi2GMCGtXQu98bCEoWAQnsqJlh5FrJV1mmS37WAI4fjN
         vaYAuX4E7UCOv4ZcTWBL79WNtt9LJ9UXcYCcSmBCRf03BWKoKbqO0A1aDUdATnK7x9pG
         HVgjO28+pMCSATPem0gPvibSem9hK2w3bpcqI+tPzpCl3eXz+0XuRdQEFkggaJlLzheq
         KhlsAfj4nA5l1EBxa4Uc80cPlZA7eMjvDuzP1p8PDdjHwtuW7JSe8+dkedMldy9K+uuF
         5iBQ==
X-Gm-Message-State: AB4q+uFHrIbEueYWpu5L5XKWySl6ShBnFocv5kP9r7qgZA4ZaSBYRf7e
	4M3cthgAuPJ6DaDBMuhcwUVTHPV++6V9HjGH2eZsCtuudjsCgKy2+xwo
X-Gm-Gg: AZFdTZesJ1NmiZMOmxEn+j2G5cPKx5Ei71fKfKgyj6eK9bKRnd0aogM9UY+Xl/AL2wQ
	9Lg2UijMOb/T8eIlQRZgmXhkztqym1s/im5jk1HDafSnQCcKfvRs4fNSTgRcBRjAgspOcaM65Pj
	NA5l2N3Au2AvT4Vb3XFgcSQG+zwLRNN68kZLbj/gwJgqiiFJvs5nijKhV9glSvxq00WI0TlfSI2
	tdocHKzf4g32OVi0VDrCxGYiA1wccuj8PLwT6Uk3kOmWCuR4YCVqE6HBfU/tZ7I/GMgZnecFXhQ
	KAA1I4AAGDn58BhvugDy3v50bSRM22+vcfAAPTF1RUK1RwxIrbXMFrwCuq33q3Kk5Vz3D+lMUgO
	aAWJJmb4BHtanp/Ipu+znX10gY7mmLxcri3vDrwBHuqGet5tklZyj1zb0VfXlMwunnfEp+drN5T
	Bkl9PxFveKBU618Ah5lyI8hgg+MXdSfcKhCkCTf3fkGMVaNlGa5WFwcSaQZiLO8dvoCKNI5ROKu
	A54vqv12fiuyIb5g2q/Gm22yiTdKek6cKSNd88SjQZLNfL6CtoHIP9nUK1bvUZUbae4uJE3WL44
	UhQIvsT1SRSY4Pz8b7dzAqyR56/STFtVNl2TBT41BAw9+uZ0Zc18wK7HaVUvuIISnJp81AoGl7/
	1I5oWV+GNYncKVw2NAUD67kWpNvC9B/o73w5nlk8zUaYEFKWBgPuwvg==
X-Received: by 2002:a05:693c:8806:10b0:38d:6618:3a with SMTP id 5a478bee46e88-38d661800a0mr11510599eec.13.1798792837400;
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 2/8] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Fri,  1 Jan 2027 00:40:26 -0800
Message-ID: <20270101084032.2345285-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

mcu_property_out() marks an orphan reply whenever the command returns an
error. A reply that arrives with an error status from the MCU has
already been consumed. Marking it as an orphan makes the next command
wait 25 ms for a reply that will never arrive.

Mark an orphan only when the wait expired or was interrupted. That is
the case where a reply can still land after the completion has been
reinitialised.

Fixes: 6224755416e6 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22ddd..612f994d9ecdc 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,14 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
 	/* PL_TEST commands can take longer because they go out to another device */
 	timeout = (command == GET_PL_TEST) ? 200 : 5;
-	ret = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
-							msecs_to_jiffies(timeout));
-	ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+	t_remaining = wait_for_completion_interruptible_timeout(&drvdata->send_cmd_complete,
+								msecs_to_jiffies(timeout));
+	if (t_remaining > 0)
+		return drvdata->cmd_status;
 
-	if (ret)
-		drvdata->orphan_ack_pending = true;
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

