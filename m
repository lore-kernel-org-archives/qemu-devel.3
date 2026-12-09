Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06B2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dI5t2hof
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3c-0005t4-Nn; Wed, 09 Dec 2026 02:25:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3b-0005sU-4Z
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3Z-0003zn-I8
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801141;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aBiMY5x1iNz0sDDXjWiOmJJpL34iDYA8oJVQL+1iZgQ=;
 b=dI5t2hofIg0lrgZSBumy5NNJqmXHJ+dU7BEwgasxRlsrsq90T+DbgUz7IVxSqKqAzpeXkT
 F/ULwhkxaqc/aRwlTrKZbsRVA02qPY+hv0R+vSXgAlflGt8aHbweYALzDEFsnr0QBjcHwj
 qUyLue6OPONATx7zGsT0ctLNZJm2P1k=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-513-9eckAboEMwuL9uAn1S6C7g-1; Wed,
 9 Dec 2026 07:25:36 +0000
X-MC-Unique: 9eckAboEMwuL9uAn1S6C7g-1
X-Mimecast-MFC-AGG-ID: 9eckAboEMwuL9uAn1S6C7g_1796801135
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4A388195DB9F; Wed,  9 Dec 2026 07:25:35 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8BC383000B56; Wed,  9 Dec 2026 07:25:34 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 13/16] net/slirp: add netdev-user-hostfwd-add QMP command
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-13-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-13-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108677.1222164.13102752401719595540.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3337;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=mzuUJsYlrBWzuC1hugReUp0NDB/2A6OqkhxFF1pUPHM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCn/Y/4Uh6obYoCfsbnqJ/gw7Am2lDgRnvy
 0+XM6bDFm2JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5Ru6D/9g8UzoKz3MuyhEGTnSakzdwZ3mcWk4veGu6EE9kX4LerriFWpJwGCXwimqC3YF8Qvtys2
 htO055twuYY3QHpWfBrnNUyJi+Uqo4kI5rs/BpoRSgOK2OuYXJVYmwM6J+0MVlNNydnki17Ha/t
 H8mvRRRIbotWs+ILvfXMsfxd4Ov852EnnZlHKnRtUKu9VlhSoMecSdFliNKZoepcoCmaS+/wunF
 EH/lZhuXb8hPxFwpObXIzfbjLSZRmPh/D7Qk2KAO0vjHMQuGlyVnZfxhwIJSC427UKZJ+j4KQOu
 ijo5zpBGaB9laazuieusgo2uEFN+bhk700IqQG47AUfCML1xZjuWEzLr+z6mFLWMr2j2FhloONE
 vr5uMZBvGRuu1sKqa7SdOw1whvKaqIZ+XQbLG3fuWCxw19K4XzEykjwbTPvE9osL2DQUZPRm22k
 R96ZWVa4US57D7NAG8i/xdceENVhcgPrwU/jWcdJeVZVCh818wOiphyD/qtHsnjocNNuV5lO/DD
 fVUsGL8Uh23YPhEHmO7DMhKfek5FwR8YnWcCvHZ9GfjrooVUNGAO+hKtou92BPVgm3hhByb33Su
 IKIv5HAzgCPmF1CplLwK88EOvIUIVe3nsD47cftg42SCR2Bj4dt5AwUadkTeX/p+haXJhzrWM2F
 0q5typK41CwLzXw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Host forwarding rules of a user mode network backend can only be added
> at run time with the "hostfwd_add" HMP command. It takes the rule as
> a string, implicitly picks the first backend when no netdev id is given
> and reports errors as free form text that does not even distinguish
> success from failure.
> 
> Add netdev-user-hostfwd-add as a stable, structured QMP equivalent. It
> requires the netdev id, takes the rule as NetdevUserHostFwd, as also
> returned by query-netdev-user-hostfwd, and reports failures as QMP
> errors.
> 
> This enables management applications to let QEMU bind the host ports
> itself and fall back to another port if the preferred one is in use,
> instead of probing for free ports before starting QEMU, which is racy.
> 
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> Message-ID: <20261204-adrianf-netdev-user-hostfwd-v1-13-4b4c3b50290f@siemens.com>
> ---
>  net/slirp.c   | 10 ++++++++++
>  qapi/net.json | 33 +++++++++++++++++++++++++++++++++
>  2 files changed, 43 insertions(+)
>
> diff --git a/net/slirp.c b/net/slirp.c
> index 53300aa5eed4..348c3176bbf8 100644
> --- a/net/slirp.c
> +++ b/net/slirp.c
> @@ -1160,6 +1160,16 @@ NetdevUserHostFwdInfoList *qmp_query_netdev_user_hostfwd(const char *id,
>      return head;
>  }
>  
> +void qmp_netdev_user_hostfwd_add(const char *id, NetdevUserHostFwd *hostfwd,
> +                                 Error **errp)
> +{
> +    SlirpState *s = slirp_find(id, errp);
> +
> +    if (s) {
> +        slirp_add_hostfwd_rule(s, hostfwd, errp);
> +    }
> +}
> +
>  #ifdef CONFIG_HMP
>  static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
>  {
> diff --git a/qapi/net.json b/qapi/net.json
> index ce6de166ff9b..151fe8631207 100644
> --- a/qapi/net.json
> +++ b/qapi/net.json
> @@ -1566,3 +1566,36 @@
>    'data': { '*id': 'str' },
>    'returns': ['NetdevUserHostFwdInfo'],
>    'if': 'CONFIG_SLIRP' }
> +
> +##
> +# @netdev-user-hostfwd-add:
> +#
> +# Add a host forwarding rule to a user mode network backend.  This is
> +# the structured equivalent of the "hostfwd_add" HMP command.
> +#
> +# @id: the netdev id of the backend
> +#
> +# @hostfwd: the rule to add
> +#
> +# Errors:
> +#     - If @id is not the netdev id of a user mode network backend
> +#     - If the rule is invalid
> +#     - If the host endpoint cannot be set up, e.g. because the host
> +#       port is already in use
> +#
> +# Since: 12.0
> +#
> +# .. qmp-example::
> +#
> +#     -> { "execute": "netdev-user-hostfwd-add",
> +#          "arguments": { "id": "net0",
> +#                         "hostfwd": {
> +#                           "host": { "protocol": "tcp",
> +#                                     "addr": "127.0.0.1",
> +#                                     "port": 2222 },
> +#                           "guest-port": 22 } } }
> +#     <- { "return": {} }
> +##
> +{ 'command': 'netdev-user-hostfwd-add',
> +  'data': { 'id': 'str', 'hostfwd': 'NetdevUserHostFwd' },
> +  'if': 'CONFIG_SLIRP' }

Since slirp_add_hostfwd_rule() already knows the effective host endpoint after
a successful add, returning the installed rule from this command (returns:
'NetdevUserHostFwd') would be useful.

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


