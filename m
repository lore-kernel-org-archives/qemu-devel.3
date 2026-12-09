Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480A2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SA2bB6ln
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3S-0005kh-TU; Wed, 09 Dec 2026 02:25:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3F-0005hD-2z
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3C-0003xn-UG
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801118;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=H0EDGrbjdaAR9t8v8JyOSfK6Z1RQz1W/HigtjeUOWx4=;
 b=SA2bB6lnwPeThKD8RpOJi+uLASFsEFQ20c4Kuq/8ogFA8CGQGxJazbnelVSV+yQH0P2kVT
 v7P6FeI3SBkbynZHkX1zhAvRVTB+vw0zDF86OVypxH9b+yqs89GkNg39jddJHLSb6OOde7
 ROiS/8ERAOPdjqaBoHekuCYWBgLpRnA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-349-gBCPM-hPOg20Lv02q0IT2g-1; Wed,
 9 Dec 2026 07:25:14 +0000
X-MC-Unique: gBCPM-hPOg20Lv02q0IT2g-1
X-Mimecast-MFC-AGG-ID: gBCPM-hPOg20Lv02q0IT2g_1796801113
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DDA8919225CA; Wed,  9 Dec 2026 07:25:12 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C50B5195609E; Wed,  9 Dec 2026 07:25:11 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 06/16] net/slirp: parse host forwarding rules into a
 NetdevUserHostFwd
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-6-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-6-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108674.1222164.7344660389779463552.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=120;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=jmziiGCgXfvYdHCHF4hXkvrBjvqE0xJfhlIG7lasPPE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCLAyCBbOTdPMKSVE00+yW0L9mFnvHa9qka
 HWkSCgYaqmJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5XJrD/439wb0WdFNKSfDWERx0ROTFoT0cqdMfEF3GfrN/E0hyzlMYhzbuBicgNV/SotHWjVAtVL
 lxR/5N6I1RLIhjhhtGkCU/Yn2u6AYoHt4vTmxn726MmQA1TnNl0eE3YPVs9WOBs7BUZHDZjb3v1
 DkEVFVRh8+L124pqZVmhbJYYrZhUeq1KCwc2BrLLFKlYTOvB2wQyTv2SS0uvyfioaWy8+7Rhczf
 6MA9wxfp6s9SdcE1TYk2pupHMJImLjMJvM/yxvUNuqMhVXWFzJm1rc9TPcfVM2tw7yZ1IYLzozG
 1WtHdcjwSm2p1Y55XcI+3NcJBm9PaZuxwMbgCwhcT2B1yjSV9QIbZZX625bibgARlv1mkH95jy9
 n3VwOentaMNiB00PXSinQqOmbk+GI9VXxC2zoQOBRO9mWQxN/tCbdDZeFxj5WXlC+O5AmL413sY
 BvJQ5GdO9rukl47hNGZboy220AFElRgRXIzihQa2GWgjNMBwd/5Yyh9oGTVZHCNxZNqEkWGFQDH
 olGQPT6eo4g7n5WP/9VQ6VVf7ScE0cRUq/5n8kWGDL3GsgPiEQlqIfVEZbdC+ngcJUS2Tu54jlb
 8VUOEpw+F8Wjxr1/xZ3XSSSRsF9CYqYzsJqkH3aL1tPFMiLv61SHZ8xaos9LIMWZaVP8Hl/jNr/
 e821rM8xhfGK22g==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


