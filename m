Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925996;
	b=p+EvncXvbdXxBCEDrWkgkJMMSjHyCe3O0XNuUhy58BAvnR08vi1uSh+JVAHbpxzGYCoI
	 HGnHJQ0h/xsdMmiL0Sk/i04V3ihRIeJI2c1WTmsRi0+So/+4CfXIhaDolb9GTE8eZOU/E
	 xiKjqfHa4Df9DAzLHXdtAx4fT4mRQ89BB7SH7TdZnz3DzB8HILE5ZS3z/KM947/fvlb6C
	 UzaqXBA/ykXtHmWIgEiVfyrtEBCdwLizWy8/Km6OgFztB9uYLT+/5g9PkanndA0u5DEyU
	 QuUDxlOZUlq9IjN7mWLP+SwyTFlRLzbbERTsWd/dCYZ3z0BQUl5qdv8npIE9O+zHKrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925996;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=PXYIj1vBxsuKi4yV9nez/QS10nAcc8OmASkmlKZuFsI=;
	b=QmkiX71p5XshL0AjHBWnIZXaiZoIU/zBeIRO8xSkpg8PELKD0uyFCiRVlbvd+dArAGUV
	 yo3t/XRRjkJ6gECmaP01a+wlZ+l78oIPtOydyg66rPEW6gNOEq88pr/+PyTwaWwdj4UAe
	 pyGQCAFteHrxo19FPXlsujz4Vt1+e7voduxU5WEGlMjqh4ez4tM9jcgupFBzEZ46tz76C
	 l+1ujqbVDHE8GT0CFpdX++ZSdWgbhkOllQ0WncpTVBlHXHFC9dq8r0n3ELgWg9fqrJlpY
	 ORDd0Z8nBtHTjOhySUcqjutbFBZQMJPx0ELYFAdPOeM4Ugby4ejVFGleW7AaHnnex4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pcjww3zn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F7E606A31A;
	Thu, 10 Dec 2026 18:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F7E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pcjww3zn
ARC-Seal: i=1; a=rsa-sha256; t=1796925877; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=VCJu5xzcV6Nl46NN8q+rtOQWON0NkVAnci6X/DhHX5iaOvuOhkGT7NPzPexM7RsAPVNb6YrehDjSDqMc6S5bJY6FYdiJ2+lCYYE6whibdiJDhbLmKiol23oQINgEWyqfUaUQ9EyLDbU7gQzWcczACVJcjuFgYgWh1BvIlhKXk00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796925877; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=PXYIj1vBxsuKi4yV9nez/QS10nAcc8OmASkmlKZuFsI=; 
	b=CEvDNivowPQJUzYbkPVEbqTBpPHNJ2XSHcWcieYqLoNopmcdApmfwJPmBEFt+GaGvnu1Blzb69EgMpPkfOwUFLZJDvXrZZKIlU2xFGpGkW9Hf0JyNm6jiYHfBVMZzc/PPHv8JQnj1rqhfWUn+MOvUjfseG3qNZ2DDEda4ZvQb+E=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=pcjww3znFUCqM3UwxQFJkxZbl9OidE/CAJ2qsuS9YzP7RgyoL9ef9hjEVni9sE2ECtQ2STRhplV/QupN787lTtKl4v4xk7cCEtd4EVHHN+46dzzx/4W6dJ6jQPDoJ8teZFjvn1bQydZwcOb9gIYNQrt8rXQ+ddxVKHh8UXlL+8eqVatOXcW3NwitttXomRiioGqQnzXOWCS6DiKtjT0SERdsfVYXoul8X7blhuNdCvpOYIJuQWNaYLi5TkJglG0hCAxvEH/Jx50OpwHU2zXRwyJ2L0NFoPL9dwGqrYbFhN612r9cCjh/f+558qnC73V/l3qJ//PzKaatvNLCyH1kLg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=PXYIj1vBxsuKi4yV9nez/QS10nAcc8OmASkmlKZuFsI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796925853781799.8202942362949;
	Thu, 10 Dec 2026 10:04:13 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 11 Dec 2026 02:01:21 +0800
Subject: [PATCH v8 11/15] HID: multitouch: Do not filter output reports
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-hid-haptic-kmod-v8-11-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
In-Reply-To: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Currently, mt_input_mapping() only maps fields from a fixed set of
applications unless the mt class sets export_all_inputs. This means to
prevent fields of unrelated collections, such as Mouse, from being
mapped as touch data, which only makes sense for input reports.

Output repotrs and their fields are already filtered and handled by
hid-input, which accepts nothing but LED and HAPTIC usages. Applying the
application filter on top of it is redundant and could hide useful
fields accidentally.

Do not filter output reports and leave them to hid-input.

Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v8:
- New patch in the series to address Sashiko's concern
  - https://sashiko.dev/#/patchset/20261206-hid-haptic-kmod-v7-0-3eea47035836@rong.moe?part=10
---
 drivers/hid/hid-multitouch.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
index df70b6972052..dcb601b03e2e 100644
--- a/drivers/hid/hid-multitouch.c
+++ b/drivers/hid/hid-multitouch.c
@@ -1496,6 +1496,13 @@ static int mt_input_mapping(struct hid_device *hdev, struct hid_input *hi,
 
 	application = rdata->application;
 
+	/*
+	 * We don't care about output reports, as they are already filtered and
+	 * handled by hid-input.
+	 */
+	if (field->report_type == HID_OUTPUT_REPORT)
+		return 0;
+
 	/*
 	 * If mtclass.export_all_inputs is not set, only map fields from
 	 * TouchScreen or TouchPad collections. We need to ignore fields

-- 
2.55.0

