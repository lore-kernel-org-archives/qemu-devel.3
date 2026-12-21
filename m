Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44F6606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XGDUujoY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkZ-0002vd-AB; Mon, 21 Dec 2026 06:40:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkP-0002ub-JO
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:11 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkO-00085V-3e
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853207;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dwC/w/0Zc96axgIi2dYrhoDajZ3Iea42UQDKT8FkbMY=;
 b=XGDUujoYeyItm3OFJN10WjL5EOR+r7HZ0kGPWUZFZlJ4NrJCSuqMo+ND7vNyN5sC3T0RUa
 F3Blt4NSTqafNHpbp1aEFm2/jPY8xqNJwnxpDCgwyeJsDaielwKPpIAj5HExctuI0tNqsn
 2X+e/kYSMROxJ9EVGvS5dhPoLqM/uKU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-586-ACk4MpK1PV6XsZEX8mnPgQ-1; Mon,
 21 Dec 2026 11:40:05 +0000
X-MC-Unique: ACk4MpK1PV6XsZEX8mnPgQ-1
X-Mimecast-MFC-AGG-ID: ACk4MpK1PV6XsZEX8mnPgQ_1797853204
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 48C8A195608F
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3AF7E1956086; Mon, 21 Dec 2026 11:40:02 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 16/27] hw/core: check security status in qdev_realize()
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-17-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-17-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315051.2414377.15070450549645256462.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=689;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=WsVA26crS2pwUg2j7nZij8RU+7HrbipmD57EGWs4I1I=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/ixebQ+Um2e4106rjTK9R3krC1lx0Cs+btB
 W7nNYdj6ZiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5c8IEACFWJYeWXbp0FK6vVi74d1eHwluzQS9RLSj/UAQ/vuxNNvsf9p2b2nAyYgp81fDEs9rc+Y
 f09bZQhzkt7u3MxZxIexV8g0oNy4hUQ3297WY+ZNzXDYKzmbug5QWuX2lydWIm/nD80f4lagCdj
 cknBQVvENEFqIBLv58f8dMmGJZ3ZczZgCM1eR7dS/FeM6xdIqqKjuki4G9Q2AvIna8dT3Brt5Zz
 i822+D9gU+4Iq8W52GLmckf9bTulcgvPfpc7E922zMVNGxc+fEE01IVIuz+O95zzq4wIM7q4xec
 43V6jKZBhGW5+TxMhcsEzd2SMi1j96IBSeipt6XhIqP9fqIg/ob/8KRIBBRsGHtfeBdY4R4TZ9N
 Ri9SnGDdMJnJgah6e+kraPp6vUcfxJiXoQqNs1+QPme1kfOr4DP2ewVvilryiWVjEnh2GT14QPp
 LWQ0WP0fhHDVz32Al7r4cRvwTA2F5NSzNPAu7lo9+FUL+TSIUVGJDr1QWNnPz3BD97bwFrlQiAS
 yC2pSkU9DwKchnHwTlong/liWYe/3q9/nvnZvrL9G7iJSwW1gAEHr4870UChN5w+ytDFxHl3hhS
 Lz9vmgFLOFxhP07zwfQ/FVwoAqWQCcS/uYEC8Jk25m4UDqlaQE0Vq6Cj3ZD3Jqv+fxr7TxBv4Q6
 nB1jUICI180Femw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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

On Fri, 18 Dec 2026 11:16:53 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Currently security status is only checked for user creatable devices
> in qdev_device_add_from_qdict(). Machine types have many devices that
> are built-in. Thus for a machine to be declare secure, its built-in
> devices must implicitly be secure too.
> 
> We can't discover all built-in devices in an algorithmic manner, but
> any used devices will eventually be realized, so by checking during
> qdev_realize() we can validate built-in devices indirectly.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


