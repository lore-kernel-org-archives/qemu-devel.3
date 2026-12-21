Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8206E606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DlI4pl3/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkA-0002qK-0q; Mon, 21 Dec 2026 06:39:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbk4-0002ox-3e
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbk2-0006IL-OK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:39:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853186;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mh/n2OS8bMxpNuK54VjZAhGbBjr/tmYbEXwUAQh/B/g=;
 b=DlI4pl3/Ipv26zG5V0nLWlxr2NEoxu487+jhbwSrp76oPWeZUM3dsEVyDn16XArXqWGBx5
 GqpOXJPM6RQbYTJyTP6mpaafZOdU3b9D878njpcc0P3/8NQlvRIcUj5W2ORc1bbhPZv0i4
 6KfVR84kKkMwa4CyzNvzMb+zfWsFJqI=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-139-QGNhICH2O_mJ58YnLbZ8lQ-1; Mon,
 21 Dec 2026 11:39:43 +0000
X-MC-Unique: QGNhICH2O_mJ58YnLbZ8lQ-1
X-Mimecast-MFC-AGG-ID: QGNhICH2O_mJ58YnLbZ8lQ_1797853183
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 02C84195608D
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:39:43 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2548430002D9; Mon, 21 Dec 2026 11:39:41 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 09/27] qom: assert that the parent class is secure if
 object is
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-10-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-10-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315044.2414377.13199099946305983091.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=606;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=dgcJUX5oqYrfhfaWvHXpnHBCxYofed7XgUOI/sztpRY=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/iUsg7nplvFcn1DN8mIAxeQ4Cmf/UbOlA/L
 czjIUlMq3mJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5QIdD/9HXDBO52J6XjQ28bymQ7eSHGzcUgrx4cKXIjTvYWzqCZ2x+tmceHPXAzdZfq3dan1Ghw1
 J8CgiLqD8APxY8e33KcnpI5bAhGN+dPag0lMc1F3DN4Y6z8xMmMwBe9YamqZ3ylOHyS85c9FTT5
 WyZrdg2DNemIDwWvUdOOcvMH3Yjjb2CV+9mc0FoEFfDVtPv/YZmpGACVVbCKDlE2FmHtpNqYJbi
 WmHwtFq7yzEBGIKwcwrU/lW/noZRxni16geUmhnAlQki2nV+52IvgFVReA1pJijLv+EyobGutRV
 hd9BDBRBQ210vlckJA+c0zKowddse/sXyv5hTxN9hVmP7C/4hEYG7QDhEH1kQ8zxtikl6iByyDC
 W6lTyAhbHnu2cPs9nWCbl9jJgXrj+6qlXQwLpUw+JoO4A8u01Af+uLYouVVZ+8+A9E3t1kcJBJO
 RcSISbpQ1+0vfC1+7SBy8DX/qwJDUGb8oJJTFGoD3UCVzZ3i7Ggs8jppUiHNR6740UjwKZA2qGL
 Crm61AzK5nGcO/1DRBjM3YBK50JJBnhK3Iu4D+gqBysnIhJFQfCRRFzA10YEMYGD/ek+VhZb61q
 XwZJXCr0TlgIUZF1d0CPpjfR9groQl17ZizO+8+iUpSNFOIOmlJlcekBHld8dmIzBSqgZre0j4W
 DojHXMz6M6OrmyQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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

On Fri, 18 Dec 2026 11:16:46 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> If an object class is marked as secure, then by extension its parents
> must also be considered secure. Now all current parents have had the
> secure marker added, make this rule explicit by adding an assertion
> during type registration.
> 
> This will cause tests to fail (abort) if someone does inconsistent
> marking of the 'secure' attribute across an inheritance chain.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


