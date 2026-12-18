Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81E0606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QokK7Hqi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVrf-0005Xz-0O; Fri, 18 Dec 2026 06:11:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrP-0005FR-UW
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeVrN-0004Jn-LF
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:10:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592248;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RLA+kHbppavNPf+IHGpeNyXKtz2r7tgDK4FrIJ4Bn8Y=;
 b=QokK7HqikPE3gCsUK6GSEcgTYJTtOhzE4OlYygiRBDakgpgI/LbEuMm5/BrDEVdOdLzFJ/
 SLBulW8n47xRCx3lruHEFumo5MP8FV2/7oNa2puIBOe25h5IINnFb1PWaNHObiPxIzBaYy
 UfL37Zoi/MYyO93/wjcEXe/Zvdj8EDY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-665-7EMzX-5UMMueanoPPDhDrA-1; Fri,
 18 Dec 2026 11:10:46 +0000
X-MC-Unique: 7EMzX-5UMMueanoPPDhDrA-1
X-Mimecast-MFC-AGG-ID: 7EMzX-5UMMueanoPPDhDrA_1797592245
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4646C19560BB; Fri, 18 Dec 2026 11:10:45 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 444C8195608B; Fri, 18 Dec 2026 11:10:43 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 15/16] net/slirp: let hostfwd_remove remove Unix
 domain socket rules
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
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-15-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
 <20261217-adrianf-netdev-user-hostfwd-v2-15-6351528cfae7@siemens.com>
Date: Fri, 18 Dec 2026 15:10:00 +0400
Message-Id: <179759220035.1359500.6693862512088214355.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=778;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=rRPuuppfmHNyzotWUMjwJlDXK9oD+pcZIfnnro5HHmo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJRSMs03mIS3HidLMrgx+9fWE4Yas78TQsXabl
 g1/APiOGg+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayUUjAAKCRDa6OEJdZac
 5TLfEACtMSiVujbidhmxLgrzEazKnhF7XtyRow2G/qFwGcZhMgb40ziNJ6px4cdt2M4RXqTeNCg
 tL3m1HR2LQgwEx4OJm0Sn9aHxnFKKCL5IENvS5RI3xnYEqh0QttHx/bZifCXa/PmYZFxJsf5ulI
 O16Ayhm6wzkwO0/O0l/cLRc3yWsSKJ+o5OSAmKG6HiNSLy3zjUSXMKGUN89kqiLhcWio1Oo5etf
 lPedNoU+xYOKJaq+hSYT/vqoksysoyNLI/0i+lNzGPbrjGy575Mjqp1zGl9YaXNjReo6vd2z1Tq
 ufP+s4b3hUWnAgrZgGhFF6gWPd4A5i0Ku9GSjIZSGKsxfZxUxulE7ddP/UqUrKSb/epyJrNKKSc
 0TexAdSrtzGAETOvuBZzNQg5fZK4JBMUjLpZHHD8TroVP5NoxYp0jQJtqzSMDL0IIpK1jikRN9B
 4qojkEqQ3VeI00XvQgiZSeLi8MCEQrUb9mw53q31unCtqUNYzuv8Aje99aE/5Bpm7JDkNjsl4aV
 3Wk/K0au5/4Mvv0f/7qImMCphjiKnHNNuebkkXYWy2lC+7PL4+p+S1wh0RPdAHZl2MWhQjVYLqp
 YG9gZul6kdT/hoIajaWiqIsv+A+a4/O28j0/9Zf7P9nUe+sBq7a3IXYhK8atM61ZmIOVAImImFy
 p58N52KMSty0XeQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 15:51:44 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> hostfwd_add already accepts "unix:hostpath-[guestaddr]:guestport", and
> netdev-user-hostfwd-remove can remove such rules, but hostfwd_remove
> only parses TCP and UDP rules, so a Unix domain socket rule set up from
> the monitor or the command line can not be removed from HMP.
> 
> Accept "unix:hostpath" in hostfwd_remove, under the same conditions as
> for adding (not on Windows, libslirp >= 4.7). A relative path is
> resolved as when adding; an empty path is reported as an invalid format
> rather than as "not found".
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


