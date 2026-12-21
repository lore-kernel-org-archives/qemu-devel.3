Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E704606A33B
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aTJSEroT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkP-0002uM-By; Mon, 21 Dec 2026 06:40:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkL-0002tx-2E
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkI-0007hX-PP
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853202;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=R9qxJL0Q6jIlY5nP5tU6Af9sq6kxtH0UwwT1B3unsWo=;
 b=aTJSEroTYNrugqg8ZGKuA2fT+znAoonwffgSLyN/2wZJadWHVxyiYBR0AoEfPLwTilZC/a
 ueGHMOuAqGAXDM2BCiq5YagmAllQ5wB38V3fFXEM09tL3b0tvVE9d3JhUWZnCeZ2M0F3Ea
 8l7lyD+WMcjOyhigNCCUxvyfqXbh78o=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-610-Kf1n1iS5ONWfeizgCtrxvA-1; Mon,
 21 Dec 2026 11:39:50 +0000
X-MC-Unique: Kf1n1iS5ONWfeizgCtrxvA-1
X-Mimecast-MFC-AGG-ID: Kf1n1iS5ONWfeizgCtrxvA_1797853189
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5931C19560BA
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:49 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 319A01801A62; Mon, 21 Dec 2026 11:39:47 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 11/27] hw: add 'secure' marker to built-in devices for
 s390x machines
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-12-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-12-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315046.2414377.18117762906994437708.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=293;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=Mls/dIV3+H0dSqYP+TTh2GtxxRkaGBQgJ0I9FG4vufI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iamtLMHKi1NGD2F7r7VR8BV0VXiWrIWg7n
 RMc5ruEtPGJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5bUhD/9lKpkdc1RGjHXmVOoNd+OuywrBdp1WfLm5ttqpxztmSCskuZFNaVdBjeI2yl2Q3GpekXO
 Oy+VUwn8nfnL5xONhhuC5vT+kRLQJiBzR9mtDPOz6m3ayFjwxyfH7ZM2IFoLCiQaPdUTVvHshl+
 BjcoUS0ccobgln3qe3pORFl8snX/b47f5EX7aEQrupIJ/WshcnYpjN3FDe0q56LTyF8gLr4s4c+
 DiKg077aq4prYfj21WXC89tn+aadJc+UwqpcuY9wUeasFNf+kJKGFMNIM130e4J9rgBIxV6e0OW
 uJarznDVFqTF2xCEFwoAEygo3u35rDKhkf57E88Px5OYlxs+iW7PGBkFnC2Lz/F9T/GJCLD3nLh
 VSuu85albWj7GYxerMqT5kGlfmp3CcX2nhKv0m53B1WTGYN1uTUJBjNlVNAjmdP6ndlxB37OQuI
 4uaQs8Pc5IdtJ9NqUlreuJi0J3bFBZ8F7qVDA68GQ0xRWL6SPaaQ0qeVC3fd8TwyOFxd8cRhIFP
 /gF6Vgzsi1d9gzkUlDgSybxiTwXbDc6NE5l43e3RpIsldT3xPnwKckOu1c+kAPWGt6RJX+QN5+u
 ZuRhFrDuQkw0k9vaTIORafbw9CCD+fcdM8btLd3P3B1nZuEI0s4hUaDfFenOoPMQK0zX8poqqTo
 yx5RRLI4OvWO/iw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 11:16:48 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Mark the devices built-in to the various secure s390x machine
> types as secure.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


