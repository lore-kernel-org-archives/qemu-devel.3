Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DCC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MgCN9GZG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3V-0005oQ-Kl; Wed, 09 Dec 2026 02:25:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC38-0005aS-FE
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC36-0003TG-Cw
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801112;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xyZhYFuOebnbnAjur7aafFf2KxPuQLmWmo4UxZnIWfk=;
 b=MgCN9GZGcfXEMkZFkwt6EatM07R53b+lKiCnkvGqNwAmwckUzqmd3x0h3FiWGFWV6XOJIP
 +cTbGyFbyCfIth71baU9PlzobuBGcs8kt0B2kmmPnp2mwXbUH3+n2rulW1RSaDXrjEXovS
 9Sdwtva5nmPUuY2Q2oq4MLLexRjI+xc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-218-GWnPMB1vO4miAUI4V8uoBQ-1; Wed,
 9 Dec 2026 07:25:08 +0000
X-MC-Unique: GWnPMB1vO4miAUI4V8uoBQ-1
X-Mimecast-MFC-AGG-ID: GWnPMB1vO4miAUI4V8uoBQ_1796801106
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2DB4B19100D9; Wed,  9 Dec 2026 07:25:06 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2E183195609E; Wed,  9 Dec 2026 07:25:04 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 04/16] net/slirp: remove a stale Unix socket only once
 the rule is parsed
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-4-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-4-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108673.1222164.9366733244196918415.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=917;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=OkUHSMybxNH7nZTxCkAOb3FTcd+wiTf3yfXWLTDtEWA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJC1IuDKmeDAQFonRCdMYcaBSeUzxXhR9MFR
 B02ZICKrTiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5dHSD/9F9eLZ5802TiyP62muCSYZPhSvbF8yn4e392w5sL0E/FEXZMRCXu4dPYBQ/Jl2FEKP4ny
 nL0Rtc7T1b2H3BOAQYR5kGDERIANWfOltf0Vg3WgPNScT34vKwbEE1VnKXYxV32zZUYG7z6cE2+
 tu0RYvh9zc8xmjbmNcBXK9aqE4v/UHoaL84COlTXD6ubtVYenm2Zjke5Ptu1Tj/yJENqgvHyARM
 Odj3/CkiTBnRrHEl967IMK2/r20GuRDBVNv9iTTWM/43m4d7DJ0qiu3M85yplE96qi9Guv7wZe0
 L0bNBphg4y8G7G66ek0UBZyUE2/63fYx27ynrg6N/bSw/RR/tkjnE5Y1rRJIOH2gZqXEp0UCs0+
 0ETBpVPwpIjsbiaQwqN4ZIaHcjh+pde4uVhmD1XoZg0CEKIHHOKsTRKaT55COtMTVeW0bzGDzRS
 4fhMxUtFglwZq3E9/nv0Jc7dgI1dur37o5JKlW1x3VCVeCO/rdMDL9AJbmmEKhjX9wTYJ1tuToM
 HGpxFr7OANPKGaCmhhmuhwKPS2dW/xa4uErwpBYiXu7tfMrvO2jqu8EI9IzSu89xh4t23/jKMN8
 xgnsbwiAKzmdlzMxtEKJ/r+vgYETNtKsIxNuRhkWlPZ3/U1zLCAzSEvrI61bUMX479cjsAZDM1I
 Gjj1JF+jSSSzdPw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Fri, 04 Dec 2026 11:44:56 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> slirp_hostfwd() checks for and removes an existing socket at the path of
> a Unix domain socket rule while it is still parsing the rule. So a
> stale socket is removed even if the rest of the rule turns out to be
> invalid, and the existence of a file that is not a socket is reported
> as a syntax error.
> 
> Do it right before setting up the rule with libslirp, once the whole
> rule has been parsed. A file that is not a socket is now reported as
> "Could not set up host forwarding rule '...': file exists and it's not
> unix socket" rather than as "Invalid host forwarding rule '...' (...)",
> and the message for a failing unlink() names the rule as well.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


