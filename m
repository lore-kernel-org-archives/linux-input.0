Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489690;
	b=jeSomRN/Irb5DGn8UAmygiW7RX+1zwwpywq9rBmqozBz6JD2qdZLkztP0GslAOxE6oA/
	 2oaJZzTqmbtqDOO6qTtWIRU0LOVMBF3Qm1U39xgZzK0vJpRqT0cpXAtKfPsZFBVmMKxfy
	 w8pnDmSQ7IG81d0/idVALD1ifcHsDy8rRdPY3jxI95mEKQ+be4nMcR8WA37aOODXGCBgm
	 +rH7gKiMNI9gLQzAAzUsC8pIOJYQFvszM2AnEEZ3IaSDEtoWkOqoPEBq2w6PhrfaxOHZ1
	 d8NuAfbwP1FO8ahTjqLj2tsRavBu9JEASlotlbe1wKwlYWBjyxgge5TIREcc2whgmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489690;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y7akyM9oSSbAjFCt+H+0C8JTKOJb2borekfdEwewzCA=;
	b=DblLX30fvZfn/Z08TxCczk6esRo4uZUsi6JeoTWTYFIO1TqQ49fT9QlfOac9EC1/EpKa
	 l09aRMa9yjSAJoJdg7REYR6trlqpadSK9irjnpBbp0CvXAFJPNXdHibqXMoU7+S0zmi6W
	 a/5pvlRBFhCQS7IcbI5c8q25tskuQjVDtE+2SnuqIbG6w9cj3vXMI4LBLgqt2oWNIJff+
	 PROtAvkIWLLZHtbhFXsY9fwTLTNk62FgnT1PPIFbkEAUdLGLX/WmwlNJlmfnKFfUpmkNx
	 rzgzGHvqsPXyHIrfnoBJMwd263WdzXZxJfOw0+uPJJaNySnvDB7tF4CB0kfydm5HIXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hamza.sh;
	spf=pass smtp.mailfrom=hamza.sh;
	dkim=pass header.d=hamza.sh header.i=@hamza.sh header.a=rsa-sha256 header.s=protonmail3 header.b=LXgcA2i+;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BD6606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59BD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hamza.sh
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hamza.sh
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hamza.sh header.i=@hamza.sh header.a=rsa-sha256 header.s=protonmail3 header.b=LXgcA2i+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hamza.sh;
	s=protonmail3; t=1797489686; x=1797748886;
	bh=y7akyM9oSSbAjFCt+H+0C8JTKOJb2borekfdEwewzCA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=LXgcA2i+B8JJqcX1FfS0o+jNTTIDAnrj0XPOC5apXU13ncy/Yb6q1Tay2TV7YlX4y
	 D4CuWOEty8k1N/Ub9fcDzAf6mKZGQJuMXX3BA+Iz18emshxPCB6j+kSbkf2odC/0JK
	 JTz4lrZ9i0gdZo+BSdhQcyzKXlpeGoqHyCGYRpn3hiaNZ8TUQ2NNJZ/gYFonY5wAsd
	 z6jCLTJD/LK2SJbu7CFlPAwuVKHl6FK3xnmIPZnHio2J6+6txiduaqk62zzaefgPiZ
	 X8rGbLi+WC/fkDmLUD6Ivtpkpqns1oJbICENBIsRwfr3MhOzo2MScH9HB0SQt9C6Up
	 OT5A6IFar40Xw==
Date: Thu, 17 Dec 2026 06:41:18 +0000
To: jikos@kernel.org, bentiss@kernel.org
From: Hamza Ali <git@hamza.sh>
Cc: hansg@kernel.org, lains@riseup.net, linux-input@vger.kernel.org
Subject: [PATCH] HID: logitech-dj: Always re-enable notifications when retrying the query
Message-ID: <20261217064058.718508-1-git@hamza.sh>
Feedback-ID: 242281391:user:proton
X-Pm-Message-ID: b98b3cd6858deb5c9fdeaa7e57066b22fb8463d3
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

dj_mode only means the request to enable notifications did not fail, not
that the receiver acted on it. Behind a KVM the receiver can accept it
and still keep its notification flags cleared. The query done by the
unknown report retry then gets no "device connected" answer and the
paired mouse is never announced.

Always enable the notifications again before querying.

On a Lightspeed receiver (046d:c539) in that state, HID++ register 0x00
read 00 00 00 while register 0x02 reported one connected device, and
writing 00 09 00 to register 0x00 made it announce the mouse right away.

Signed-off-by: Hamza Ali <git@hamza.sh>
---
 drivers/hid/hid-logitech-dj.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-logitech-dj.c b/drivers/hid/hid-logitech-dj.c
index bfba7e9b7ec..f7201ca7956 100644
--- a/drivers/hid/hid-logitech-dj.c
+++ b/drivers/hid/hid-logitech-dj.c
@@ -931,9 +931,13 @@ static void delayedwork_callback(struct work_struct *w=
ork)
 =09=09logi_dj_recv_destroy_djhid_device(djrcv_dev, &workitem);
 =09=09break;
 =09case WORKITEM_TYPE_UNKNOWN:
-=09=09if (!djrcv_dev->dj_mode)
-=09=09=09logi_dj_recv_switch_to_dj_mode(djrcv_dev, 0);
-
+=09=09/*
+=09=09 * dj_mode only means the write was sent without error.
+=09=09 * Behind a KVM the receiver's notification flags were found
+=09=09 * cleared anyway, so the query below produced no
+=09=09 * device-connected reports.
+=09=09 */
+=09=09logi_dj_recv_switch_to_dj_mode(djrcv_dev, 0);
 =09=09logi_dj_recv_query_paired_devices(djrcv_dev);
 =09=09break;
 =09case WORKITEM_TYPE_EMPTY:
@@ -950,8 +954,8 @@ static void delayedwork_callback(struct work_struct *wo=
rk)
  * 1) hid-core discards all packets coming from a device during probe().
  * 2) if the receiver is plugged into a KVM switch then the pairing report=
s
  * are only forwarded to it if the focus is on this PC.
- * This function deals with this by re-asking the receiver for the list of
- * connected devices in the delayed work callback.
+ * This function deals with this by re-enabling notifications and re-askin=
g
+ * the receiver for the list of connected devices in the delayed work call=
back.
  * This function MUST be called with djrcv->lock held.
  */
 static void logi_dj_recv_queue_unknown_work(struct dj_receiver_dev *djrcv_=
dev)
--=20
2.56.1


