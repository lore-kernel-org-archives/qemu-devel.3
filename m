Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65860606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ik0TXIE+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbkk-0003Gk-40; Mon, 21 Dec 2026 06:40:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkb-000326-7q
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xfbkY-0000c5-W9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:40:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797853218;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kn0QpkaZoojJMSuCZR8fTxsWs7FboSLHr4/MwW3gcbQ=;
 b=ik0TXIE+WeokpgSun7MiT/080GLhrQAD2Ox4Lk9M7zHR/tJ3UOL7J37jubijfIxiws5/9u
 ujuCJ0BiSF2pG4btYuRnBrBly6hwL3tm1r+1QpW39ErvUDCQJ59cfLsyeR67Aw2D1Pzp5i
 zUhITtp0CM3+MgnH2wq9BT/wJ6VrjS0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-669-_2lwJ3OXMfSw3sfnmr-7pg-1; Mon,
 21 Dec 2026 11:40:16 +0000
X-MC-Unique: _2lwJ3OXMfSw3sfnmr-7pg-1
X-Mimecast-MFC-AGG-ID: _2lwJ3OXMfSw3sfnmr-7pg_1797853216
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ECE1B1956096
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 11:40:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 17A91428; Mon, 21 Dec 2026 11:40:14 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 20/27] tests/qtest: check security status of machine type
From: marcandre.lureau@redhat.com
To: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, marcandre.lureau@redhat.com
In-Reply-To: <20261218111704.1516266-21-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-21-berrange@redhat.com>
Date: Mon, 21 Dec 2026 15:39:10 +0400
Message-Id: <179785315053.2414377.8472754541453489896.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=609;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=lDaZL/ukNMept3FZMrIcY6Djt3QUil3VKYTHYJ5VACc=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrKQ/imkeXZmmVJTA3uWIb61fuo60XmCytQI9ZU
 TwTgeibV+6JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaykP4gAKCRDa6OEJdZac
 5UvMEACObnJ+zHTmTrNvZjGwFPz6k8bO0++t/2Kn/effQOR1S6B4xqblltR5A7v1JiMCcoOF3TK
 f/ubiLXzzLpHPIo07qejZZ2pLrQ0mGHv9b4d1hP10zEeTAP/XdfJOcRHTJqgiGkfm34MoMg1OIt
 0wSuZ+7mvwrqafR3IPLdESQOT6YLHBFd3BPM9dnLo+LP/MVK6FbBgNP6Cg2EG2CjfE3rL+Po/vy
 ie5K/F2V84WijN2/O72QDgpincD7kCE4acZTeBYVJ5HQmJ7+168/QLuH3TnQbiooocL7kuFXNVy
 IHMyKK9hu+suKL1dpgu01MwRiZWWKvZ0DSjrhrPZsHI+OJmWEASQpKh6/MFOL4jJNbXUDGVXPgE
 VPqeWx65aRuDOgDwM4Jfr2j9iRomcvjfkvvKZRrhX45UqRpNlb3zo1wHdZfBvNiuzz+y09FGEd7
 qqFSSCpM9uK4joGD1yFo6NHqGg27NnlthxWCfWWXEqYhnPOxZ2TKxWYftrUc09P8I92c5gks7A3
 jfvt9JdJze/INoWN70cQKTR2HEQfrfEiFkYRN+OoJdQlZ5JeHcWp30rrSSL+qDqwxuGJf6yKy9F
 2foFk/WLH25Qqy1wSMzIHjZ/Gxb3TgQPeONWXYflbvUQNr50M6Dc8NpL3E1NpF9pfobtnkQZVwQ
 RhenQqU2rorJ0mA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

On Fri, 18 Dec 2026 11:16:57 +0000, Daniel P. Berrangé <berrange@redhat.com> wrote:
> Now that we're enforcing that built-in devices must be declared
> secure if a machine is declared secure, we need to have some
> testing to catch mistakes.
> 
> The qom-test already spawns QEMU once for each machine type.
> For machine types that are declared secure, ensure that we run
> with -compat insecure-input=crash, to prove that all built-in
> devices are also secure.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


