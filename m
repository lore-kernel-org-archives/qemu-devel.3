Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B47606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EeJkDeMW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3Y-0005rG-Bs; Wed, 09 Dec 2026 02:25:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3M-0005k0-K2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3K-0003yJ-Kb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801126;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4uYocF5AMqKsBx/9+FYf+xontJJnHfd3lRIh/orkSOI=;
 b=EeJkDeMWAC1aeueDy49ZIC9l1NUE9PHnovF2kkF+4PoL9Yr8wuCOx6qLGRVuy5gljycXAT
 iGVbzp9F5TqCnxfMekATmhAO50IF6AG8aOyvfNHADRU5LOXOv4S2M1Rf8FAxqfMupyZw/z
 GmjhEUQaOhO03c4mmO15ep9xX9kdcuE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-UlLEPehFPEiyeVK7jI3fyg-1; Wed,
 9 Dec 2026 07:25:24 +0000
X-MC-Unique: UlLEPehFPEiyeVK7jI3fyg-1
X-Mimecast-MFC-AGG-ID: UlLEPehFPEiyeVK7jI3fyg_1796801123
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D9384193DE1E; Wed,  9 Dec 2026 07:25:22 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EFA4F1801A6D; Wed,  9 Dec 2026 07:25:21 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 09/16] net/slirp: move the libslirp < 4.9 compatibility
 defines up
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-9-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-9-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108676.1222164.15365089863019001723.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=556;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=9BKv0Gri++jLJw05Uh2WEF5+kZwzChmJmgUtVucCbtU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCtCjb3h7/Xz/8ADUiV2hrDQ9sozgMaR8ZF
 DWck/67lP2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5SvPEACDP/7UawSKCihMP3Kqhu+A2vVe43rPQpv1qQDfsbtI+odjPeqEOCyJrhiiBmG+2HL7TMx
 csyLf3e8pHIRfjFS0EHPbI5jAx0xtDL2KEnv9LlHdFRmgtkqWVo+dcSu0f7Qdi9bNSRuET5MV4l
 7lFTiMTVxjzxIk71nc3zAj/6Eb5VpBfpQhTi5RXZfFhuRSRKezhdwK2UY8h8U7pk5rH3i1ye7G/
 ZQKMguDpka82bXE3EmfHIdGleriMv1bdA5n0JYMwrengLx8jgMDlXGLMNl6vw5cZXL+o79BA6+X
 i4NI2NulTp9Cxz3LPIJ4FGOP3iwYSpcYoy6SOtYGFzmQ7RW+J/HbMwmQ8p9ktm9CBcLQoj1iFwx
 VQDNffRA/14k/STFh+DsJKXQTZgkZZ68txk2D4XeSoL+JSegiVXl7yEiCivbQq2rrpwIdWPSNAK
 pyogH8xARUjC7QtglRJKIQR3a/hk/OquTtRpLHw0P8HfCfJk5jIL2e1HT1BhrO1ucGHM1WY+s5p
 CbSECGZIGh3dA3720ioJMP4tEHkv5ZW4yvxJhQyuwHKywjzKo5uEgeiVoGv1IjiHLGSiI76vPJQ
 kR3U80q974MO7Rk1cwf9iViGdA6Q6ZUiIJLSFlxPEARdJurI++emBR6q8/l/vnv3nNcC0oa+wRw
 twCviXwYCBjHV8g==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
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

On Fri, 04 Dec 2026 11:45:01 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> slirp_os_socket and the other compatibility defines for libslirp
> versions before 4.9 are defined in the middle of the file, right before
> their first user. Move them up, after the includes, so that the
> following patch can use slirp_os_socket in SlirpState.
> 
> Pure code motion, no functional change.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


