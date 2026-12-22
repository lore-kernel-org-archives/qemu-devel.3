Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C713606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=kUrOnSGE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfnlu-0002Gn-K5; Mon, 21 Dec 2026 19:30:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xfnln-0002GX-JD
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:30:23 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xfnll-0003X1-Bg
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:30:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=g5geAO4S9YQQM04Vv9TGvBn40iUj3O8Kc6ojHXCONSs=; b=kUrOnSGEg+HHrMke
 YRyHaWdg2u6d8L9wvw12HSE0eCbYPMYLZgoINvfuZm/Z1cXq4TE/9nH84HlwFGqHE5lAyUoCmecT8
 BjMcpJ1OZnrbLj5CIvcx/ybCHxZYZf16AWOq3ys8gbFmWy4B20D1k5+McPWTiKtUR+UOXGCRO0JnP
 Y1F7TeZUBkuW740J9NPh/87o8beFFlIxbRhGMcjP4XD9CxjaLQiq6f/I5a0NZks+XhBiHfj7+oUer
 HA+n87yH2f0DpEbM1GqtkLlQ4HpUsoQ6QCbXLPyeMvgJnhK0HAVNWQ6HARpTNBrtblHNYy5IPrs7L
 UYANcjiz7cemoefqQA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xfnlc-000000023em-19mQ;
 Tue, 22 Dec 2026 00:30:12 +0000
Date: Tue, 22 Dec 2026 00:30:12 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Thomas Huth <th.huth+qemu@posteo.eu>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH v3 15/16] net/slirp: let hostfwd_remove remove Unix
 domain socket rules
Message-ID: <aynElAa9HYS3WuLN@gallifrey>
References: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
 <20261221-adrianf-netdev-user-hostfwd-v3-15-4a1c4364d9ac@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-adrianf-netdev-user-hostfwd-v3-15-4a1c4364d9ac@siemens.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 00:22:15 up 5 days, 8:07, 2 users, load average: 0.00, 0.00, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)
Received-SPF: pass client-ip=2a00:1098:5b::1; envelope-from=dg@treblig.org;
 helo=mx.treblig.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Adrian Freihofer (adrian.freihofer@siemens.com) wrote:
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
> Drop the TODO this resolves and mention UNIX in the help text.
> 
> Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
> ---
>  hmp-commands.hx |  6 +++---
>  net/slirp.c     | 46 ++++++++++++++++++++++++++++++----------------
>  2 files changed, 33 insertions(+), 19 deletions(-)
> 
> diff --git a/hmp-commands.hx b/hmp-commands.hx
> index f0b8d8914c..a8b43fceee 100644
> --- a/hmp-commands.hx
> +++ b/hmp-commands.hx
> @@ -1392,15 +1392,15 @@ ERST
>      {
>          .name       = "hostfwd_remove",
>          .args_type  = "arg1:s,arg2:s?",
> -        .params     = "[netdev_id] [tcp|udp]:[hostaddr]:hostport",
> -        .help       = "remove host-to-guest TCP or UDP redirection",
> +        .params     = "[netdev_id] [tcp|udp|unix]:[[hostaddr]:hostport|hostpath]",

Although I think this is only used for help printing, I don't think it's right; I think it's
something closer to:

   ([tcp|udp]:[hostaddr]:hostport)|(unix:hostpath)

i.e. you're not allowed
  tcp:hostpath

> +    else {
> +        goto fail_syntax;

This is all fine, so except for that very minor params:

Acked-by: Dr. David Alan Gilbert <dave@treblig.org>

although it might be an idea to do individual error messages
for some of those syntax fail paths since there's a lot of
different ways it can be screwy.

DAve

> +    if (host->type == SOCKET_ADDRESS_TYPE_UNIX) {
> +        if (p[0] == '\0') {
> +            goto fail_syntax;
> +        }
> +        host->u.q_unix.path = g_strdup(p);
>      } else {
> -        goto fail_syntax;
> -    }
> -    host->type = SOCKET_ADDRESS_TYPE_INET;
> +        if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
> +            goto fail_syntax;
> +        }
> +        if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
> +            goto fail_syntax;
> +        }
> +        host->u.inet.host = g_strdup(buf);
>  
> -    if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
> -        goto fail_syntax;
> +        if (qemu_strtoi(p, NULL, 10, &host_port) ||
> +            host_port < 0 || host_port > 65535) {
> +            goto fail_syntax;
> +        }
> +        host->u.inet.port = g_strdup_printf("%d", host_port);
>      }
> -    if (buf[0] != '\0' && !inet_aton(buf, &addr)) {
> -        goto fail_syntax;
> -    }
> -    host->u.inet.host = g_strdup(buf);
> -
> -    if (qemu_strtoi(p, NULL, 10, &host_port) ||
> -        host_port < 0 || host_port > 65535) {
> -        goto fail_syntax;
> -    }
> -    host->u.inet.port = g_strdup_printf("%d", host_port);
>  
>      err = slirp_remove_hostfwd_rule(s, protocol, host, NULL);
>  
> 
> -- 
> 2.56.1
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

