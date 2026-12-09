Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1101B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=S0/OltGC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC4Q-0006TB-3h; Wed, 09 Dec 2026 02:26:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3k-00060l-16
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3g-00040J-NL
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801148;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ahtmh70ZSfgdfnsMspGbf8sjSM+oXAS07SvgvhiCs8U=;
 b=S0/OltGCgBJxHkU/vIT/9JQRgHFyz7QLV8T/sOmYjhQ0/v8kdbOf+lv23WtP8ncMDhuB0e
 Ahvb41v5F5Sxb1GslSytKx6D+AYsaWbK6NUD/MHOPEQ1WReS19lmD/Hqq93cA22X2ZVMrz
 o20HVR3jmpR/9OKYCkKsVJVBBKhUCqA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-PQN6iYovNPeQB5Zl8V37pw-1; Wed,
 9 Dec 2026 07:25:43 +0000
X-MC-Unique: PQN6iYovNPeQB5Zl8V37pw-1
X-Mimecast-MFC-AGG-ID: PQN6iYovNPeQB5Zl8V37pw_1796801141
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6EF0B1913F2A; Wed,  9 Dec 2026 07:25:41 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B7996BA2; Wed,  9 Dec 2026 07:25:40 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 15/16] net/slirp: let hostfwd_remove remove Unix domain
 socket rules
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-15-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-15-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108679.1222164.14195576207924492581.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=790;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=8+psNadMzjzJBt6wdgyO3UEO9HXAPhd5+M6UyC5Vf/I=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCKrg9iaskXl/7mhnsZWI15y99cGduAZi8x
 u1n7wNbCoKJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5aRjD/9kUVMPG1VGs5TPerBa/2ilgGI6CCOciEEpKpZFC3u5N7AiZX/T40teeTjDHKzLFtuZvbR
 7MEWmmwX0ScX8Db9bNylbvt0/i6+mHT0msfNN7dqnOo7OFVnm2iGnRuTh8TnLgEEr5OxFC7DC5V
 AZTHFp5+RsJUj0Bhxdo+2GixakKmTU86NqgaLSJUPGP4hrcj2kZINA24s9vLJQrh4KuP1HB3Wzr
 ylC2H1CdjAUQzZRVtmCD4wqtKGipKfMtfsOPIeqm3P3a2S0eq/46rBmEiuGvyFOGudfuo4n1exZ
 AtZOVeK3/YctUXP9zPpLeCG1B01duzEjHyYc1fkqk1II0jWAfv+jhxgyr+0KJMEPmsFkPs0p4ED
 1SrYNnuIDsN4cmn6l58pxhuii0WXcX8GvHGpHVDmKDgAqFAXMqXhBSg/aKcXpIyzthKqeOwpf4X
 V05PNTkDjMF7ybE/cfpoDiuqxlOI2d62hXYpF4HXVJ+NY8FS8x6DNtdLNQ5vSJ4JrGUmmMiMkQV
 TJVFGS/ArlbCzEJ6DO4jDByeJtjUpVSpGWrSncgvKH1IGB2lT0BwcHOfYnlVLm4a4XIKlOu8EiZ
 5k+k3YAf3EEUoWjTYDjS7MiMxWZqOJv0216UiC+CEl1keBjrQHowHiXJmDh9gDEc4ZiJ+qEPC52
 hc+SoW8Kwnf3aUA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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

On Fri, 04 Dec 2026 11:45:07 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> hostfwd_add already accepts "unix:hostpath-[guestaddr]:guestport", and
> netdev-user-hostfwd-remove can remove such rules, but hostfwd_remove
> only parses TCP and UDP rules, so a Unix domain socket rule set up from
> the monitor or the command line can not be removed from HMP.
> 
> Accept "unix:hostpath" in hostfwd_remove, under the same conditions as
> for adding (not on Windows, libslirp >= 4.7). The path has to be
> absolute, as when adding; a relative or empty path is reported as an
> invalid format rather than as "not found".
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


