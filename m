Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377802;
	b=V9mOlhd5nLFC4jhJux0stetaQOCCK+RMJO+Z/U8t9zOI2FthWWgda6PTZ9BRSudcVxc7
	 gXUO5ZenYdvBVniqfjlRXGp1vijlN/r2ypkQ6ACgtjZ4QB9JiKvR/MYDxDwGbmecOfDiV
	 Xktn2LNWZNn/jL+6Fo8B+l1OgsGPONppg/Ri6onIsYXNYZhhOT1e9iIk4w/QCbUWG/WoP
	 T+lELzt0M0BYVvCYXJHR5VuTVoxFt7yQHd+5D9VfNFKnNHpPGLnwYLy+jS+dR4EIoo3kw
	 t7Zg9fxueTsJE0liDGfdMJqFrKYjbANbYl3z5lpdiJ89NLCRq8YM7QZ+OVeQX6FNXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
	b=BCTXmkfGwF6y6wn90fujuURqkeZZgs4X/dSW69c4+HNQtGJVvfJtIjxFOYPQyWynHmku
	 IfE28NuAT6Hh7lW6Sm8jI8v2Or+cBEaH4z1ml2mdmQxohkFlN0+prbqCth92J05VsNmVa
	 uenrlTYrvhXDqPJZvZgY1sFFXq+6jW/h7K0mJcAcUUKxn8Mu2wFfrLC09QGxMUrAzJlOI
	 0vuK5VMCljCowBR9pH4bfIt4/PP7o34xDTh9i3bE8H9Ylk98Uqj9fZWzUJfKbtuhPhXS7
	 WbJE2IGAPLlFE9nWul1KRRRUaagdphSBfE0pmQFXnjMmeh5q/6wI0gZVq1e3xFQDwIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF86606A31F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhyCLJWN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a4e434818so697345eec.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377801; x=1797982601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=GhyCLJWNI43byxQcil9+GsYZ09U2ilH12AKPhACh9IT+mbBCg+5eeKPxvV3t6ke2kN
         9MyZ+ruEZ2Vw96UeX+U2JSb4ek1viPnhxKaOCYBfxVQBPiLtKHwnR9Lg6kH1LjRlcIQP
         S+9MGIHpkp6sOXjleqUVeI3SWiPEXVxfcAczyTqsH583iEpSgdXuymQo6Nx02ywvlPyK
         7Vwrk1kMsdIWc3kKagsKQcREiPZR9f+68X8QQ4TlESRRv1g+vdqxYEVZdC8/ae7iYu3l
         52gpNQ9+GS7nvFajWoCvKXJVGqYtwNDm2k1g7z/0RvLBtO+teh5cTX8y0WLSIP7uE8mq
         vBgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377801; x=1797982601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB8HnInwcwn4iLXn64jv5jM/XWE5m9wRqt0eFuNNMN4=;
        b=iIkjW5kKWobVkybcEf8YvDIkNP18xaZ6lAwPL2w6zSaAcXSwAq8l8jvPHFy9erDHBO
         wQ4QQiyJ8tCBB4mD0u9JwM37j+P3sJ6qpj3x/eGXn4I15G3hUUY5XhktgQIdysxXFNjN
         Nqx9U0NtSXbxDn3H9rLDG7FJbqfGT9yM0jNnhunU9nDkgl1YjS3JmWLO8FqMbQzP1c3D
         Kz/1kt0+WHFUUOgG1gtDbYQ4Wt+Tm5MpjTyXjeWCO1okvD5CCK1U9a6cqTGlEdO9p7Qj
         JYBbW0LfsEdiIueP7MRxLFsOIqSDIkh75pY8WnrdBjBFlGiPKjgosIPwOtM5toDXgFQR
         EA5w==
X-Gm-Message-State: AB4q+uFyJy1lx3Id8BJfPpkikN0whlyepBHf7R6MisIdDz/OoVpEYN4K
	RucTis/M9nuYTuWLh6h+D1Q0Q2Gvyxh1QYCdGn7ICBcPTwO9WCw/LXT5
X-Gm-Gg: AZFdTZdYWrbdVWLE/dBNZNRM3R5qDik1Uq8kga2sr7Xpn3Dye5dBex0MBeglUvGs+nU
	DW2tLS+ql4WIoZag9IFOr8QqFiPH7WjS0+6ZqCe3GHg4wkrOWcvFeo6vhwgVwv+5WpXSj729IRI
	WgdfuPh6G4Yx6+WR9ecaHx039H06+YRFKakiqnK9AYojdO+ldM7won1UG8W1tsFuItYENU3Znjs
	y5S3COaOfjyJlcgI5KnSRApBCVRsHpP3lKgx/jKXXZv08bYEv5/FEXGY1Xs1IqhMSudmdrgH8wi
	MSaZ+hZ2nV8182lcG0pv2WfFPUXaKd6VdhRwBGftXulMm2QvLpiUOtsgno1xCr1KQxb/zYU6JpZ
	Z7QQ8j/vfnLXv2hi7dMMHrzcyt0nGKxlWQE5gbKUHZa50P8Wo0x3jb0wL8srWq1yOySxZDr82yA
	LaLZGUl7U7hhNVXncNuUv9yy06oZ1AciBD+WyW1Ag+13Q8N+KO0oVyMztlt525SlTRRQkB5rJZ+
	A0xSoFRG8KudAsp/PKYPaP12bfjJhO0S8zkTUt+9JL4m8t612ToQls59+HeA+kzJLItNzuivA7O
	L54U0J+Zcm31Xq3iZRljJFzlkf5sH4q5nWp2sC/JSjLm2bbi89YgDPZaopYiQC6Sav7YV8b5oVM
	U9mSPIvIB3Baqx8xXX0ObZwLPkie4Ow==
X-Received: by 2002:a05:701a:815a:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b8eee7fb0cmr300890c88.12.1797377800622;
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 2/6] HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
Date: Tue, 15 Dec 2026 15:36:30 -0800
Message-ID: <20261215233634.1433248-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

Fixes: 6224755416e627badf69b330afec9ac6b85e5098 ("HID: hid-lenovo-go-s: Bound stale reply window before reusing send_cmd_complete")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index e77c55fb22dd..cbcd3c7622b5 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -463,6 +463,7 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	unsigned char *dmabuf __free(kfree) = NULL;
 	u8 header[] = { command, index };
 	size_t header_size = ARRAY_SIZE(header);
+	long t_remaining;
 	int timeout, ret;
 
 	if (!drvdata)
@@ -506,14 +507,15 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 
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
+	/* A reply to this command may still be in flight. */
+	drvdata->orphan_ack_pending = true;
 
-	return ret;
+	return t_remaining ?: -EBUSY;
 }
 
 static ssize_t gamepad_property_store(struct device *dev,
-- 
2.56.1

