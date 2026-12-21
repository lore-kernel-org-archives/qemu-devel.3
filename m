Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76733606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SJ3CuNvL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkr-0003iI-50; Mon, 21 Dec 2026 06:40:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkh-0003F9-V6
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkg-0001Jf-Dt
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853224;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fNXsrEwqFYX+7hyQutOXnUlg4jTcagJyz25qih70ErE=;
 b=SJ3CuNvL64qVBbbi0Yu/o2vOMy8NiLEjoPiA0E6SesiYNu7/pL8WjqlpflghC/KPdG1C56
 +3jZXsJ65/F9qNHNLl0TTFXiLMTQYgvVts6AAeGfdf9nWa0hX4UNbGGQtJVbSWAlllk9Pv
 syYTTpZhgWHrN4rx69wVBvMEwCjyTN4=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-226-9JkrbUkMO5-gc6GFV9NrwQ-1; Mon,
 21 Dec 2026 11:40:22 +0000
X-MC-Unique: 9JkrbUkMO5-gc6GFV9NrwQ-1
X-Mimecast-MFC-AGG-ID: 9JkrbUkMO5-gc6GFV9NrwQ_1797853221
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C7BD71800495
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:21 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 524561800BFC; Mon, 21 Dec 2026 11:40:21 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 22/27] hw/core: check security status in bus_realize()
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-23-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-23-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315054.2414377.16857894482304258495.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=683;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=sZzr1jWaKsS6s6nr0NAiGVbBFIYsYWUcTow/FJwVRHg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/jsoNApZkve7+PFuCS8/mJs0GWe2nASt1TA
 gQjhjqLPoGJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4wAKCRDa6OEJdZac
 5cDbEACnhmQJyCm9EAP219mDAXU63xt60dlJRZo7cNYso1JXiDvRBXNpJPho7tnwFvk8xZMpP2T
 fQ7gBEiK44/45K+cOZQ2/+juo8IVMABrIIizQWBhEvrRK3Il8gEZp7Bd6Q0w9uWZGT2njv40pEd
 6YK9Z3aniUGilCbCxKjdGsGDkeO1ad0k8WZw5fY1EPUhA7zZYwzBQx74Smf5aMkg2c/jFXUTvHS
 zOik0I0NhmXZe+4bziwciRNod4NiWAB6YAF6s48oSrKT2t/r81h60lRKUxq6DHn9TeRSlFQy8s1
 RBbV2FUeYDtMsmUyMiEmJKsleF2xgMKXhtNbEa0EAqjdmWGzwlsAiuX+wCyPSWy3KeMAVL356U/
 WieP+ui2ec7Gz+m5F8yYC0WhPNu4s1TAyvzrWH5MuPdPMyyRMfimRKOz+6Pxq4x8rnVmGO2loPw
 j3P3SsUMAqud2yb4TlFeL678w4sQyWAgYYhsNoRowSu0LYVuRQaET+UwUbg+9XzPO01TyKFsPEN
 4oUFF4Jr8Ohvka2Iju9JAQei35kHST60qRJ7QRhPymIgfBoX7/Vp/S2Sl49NF3WTAwF0aqwDSMg
 QWGnuo111bMiGgolz+ENdWNBh2jcj9qaI3RPDGl/VFlBY/RIqS3l6QLaEexTCwqGo6O0nhyjUNA
 AAbRHwzvYWlZR2g==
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

On Fri, 18 Dec 2026 11:16:59 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Currently security status is only checked for user creatable devices
> in qdev_device_add_from_qdict(). Machine types have many buses that
> are built-in. Thus for a machine to be declare secure, its built-in
> buses must implicitly be secure too.
> 
> We can't discover all built-in buses in an algorithmic manner, but
> any used buses will eventually be realized, so by checking during
> bus_set_realized() we can validate built-in buses indirectly.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


