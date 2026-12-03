Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F68606A336
	for <openvpn-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q8iF7FKf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NYCp6OoL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QW3t+BYb;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=fLgnD2q7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=xJpDhm7WFL3n9+9yxxC29p1YA0gJe9Mw0piYlTfT/Fw=; b=Q8iF7FKfifCS9lmmSNDfgkN3oh
	bOJrBGO6xCDT1yaPmK3NYoaXNvLB7CN+cEJgDhIDASoxp2IKvMEnT7k/aWyT7IufCQXlVnTGGW9WN
	bdAY6J2sZGcIsomEDtdaA3Y8q+rvvIZOzIGQIfBnDylKnMXADc9clZ5hH0TYB4foRP3E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZ2rn-000000004nF-3h5I;
	Thu, 03 Dec 2026 09:12:39 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZ2rm-000000004mj-314d
 for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:12:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TXLL+st18dI54LUHdivUqPtTIIcRDuCyzCK+At+JWN8=; b=NYCp6OoLF8ZAP1OlzQ0KI1EdCW
 OaBxQskgUuH02MjLNBwVxlw297S4BskjXIf6fxzaWtNcG1CVswjfskp6QzyIDTssaLYGODOkUgadQ
 L+ClrvEf9Z/RJijftgW0Wq+d8ZYPGdLGq9TqdBKR3Hu8a+Ih4wrUxoK7R++W0zDxYWoM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TXLL+st18dI54LUHdivUqPtTIIcRDuCyzCK+At+JWN8=; b=QW3t+BYb/hny6tihjB2PooLFev
 I9Nu19BZAuuzCY8/TzJzC1meDSanWbApC/kDv9ebPA+HdSu3LK3FeTiaEqiLlfCr5/NvB7Hcr3Dt8
 NprF4oWY5MyQQQhLEPGFLqjuZiYJBLqV0tl5tFvORbS17lhKdrlrwvA7ewEZXLTTznh8=;
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZ2rk-000000001We-41IH for openvpn-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 09:12:38 +0000
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so8989855f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 01:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796289150; x=1796893950; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TXLL+st18dI54LUHdivUqPtTIIcRDuCyzCK+At+JWN8=;
 b=fLgnD2q7fJbwx2G9CUWNg9jV0NsMxQk61W1uZUOQylJo+0BsEMrPVWcV6dqccfs8NZ
 Hp4TWGK+7YwQ0M6m+rukFW2MOiUQOBtFeoHO0lhc3D1kDGDTLnzpEDOHzcSmUI7UhPFL
 K79M3Epf7HovUKKP8yphOkrSXEqWb40smgC/h/vUyKSfKVT6/oRUoWRqx22CTlFOUz1z
 v6wvTTwgbej6lhQSCdMNSRHcPFV9sk+5okWt6+xY3U+WCeEwdDycYaewK5tVZdUTAzpK
 xZjuXtXh/wUJ3ZNmIwfkDZksO9oSwAXkNHTd7vvrMS3P0cQPEoxA5I7TZziU3mlNXnHJ
 nOuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796289150; x=1796893950;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TXLL+st18dI54LUHdivUqPtTIIcRDuCyzCK+At+JWN8=;
 b=zAZyv3/0OlM9aZ3qul7RPn7or6Hd2kvYhiDCDpkw8nZuMvj/J3HJBhm0y1GcvKp1HK
 hftylIMRwUS8OoDZMCjv5NUDmyoweRCktNM/eN+3c3rPHmIdVnNP5hiJVQGCPCmN2a+f
 wnz02BdD1Qf2W9E3Tk1eBekFQdQOTF21KW2dpABvmZkFKgFV4ZzG+BILBEKfiZCxqfdZ
 Zvc9/RHqNvE1zzyqWTZh7P8cCmXLL6br8PkTyzkEuPtPQJN+ry4GXX2zHG8nI0hMYM2M
 dqTZ9m6JDg9UC242t4G41z6UWZe+mmY5TmzBzxrt+3wNRgMOxiDTGXyyguOPSgQA8dIA
 DsoA==
X-Gm-Message-State: APuU4Z+vHgNN+3etq4UPme5gIrX3lQk8ckOnITdKkjGDyRLkZLzbXePy
 qoP1t+e1xBPg/uVLrsSLiSfHToEeqd5li8ylFXlU1HZOFt0WOEjvqwf2krNMtbvhtKzpx+jWAro
 QNlM3rtRwoP9IfdPTWRnA2xT/ZgLjHXdBVYhsRuW1v5ZHpkBuKuNxQ38ROH0W7hre/Rehucv4P3
 p78N1RGg==
X-Gm-Gg: AZFdTZe9Jb/BODUzd6zJDSgY8mah6yilWm+8kOxVZkVR9sjscnWdblMqS1ZOfYwzu9v
 dmH39k6nsg3JeETPR1oP7E0LFmsimBW6ZHSXOtDx080RSNU8YQbGWgbQOxP+OlsRxoG3wos6pqD
 oK+bNJyldOIfh2cLitrnWW4RxlsmbDNru7L9CzBAz/VUUHcEdenR/iGu4z4kiJPK8IZ3O40hueh
 t6sXNH9A8+67073Ms3HeSsjun8WqNmdU8wmkokd4czwZfm1qkGd3scP16hZliTf9vH79AWDFOiP
 jJsWew+oD67wGiBIkjg/gHt4uQX/erV4UIdsK6Kbav28bTgsglB96WAkJBXYTuA5Sf98iQroYFt
 TDm+GXIrciinSLB46GXgrX7eDSZyKiIN5TyClnhYdw9MP/l6B2AyAbeUzZEWpjA5ajETjaVqjyV
 7IYSaxHF4i4YSsoeAL/DISXP31Zq0azkyKGqtXn/FXGnRXosGig64yBHi1CPfX3bdzoGcaBHQuW
 L78ZpgXLSJ2bkEaJN88Cjy+P71HV0MI0o/mXYSnhZ1++YbUOAWWfQd1K220b9Bn0Pb2ndqcZKSQ
 +A+8RiwbeZ9VOeAZWh4GJ860y1n+3m2d+FxOl+GA+ioE07pJWTN8Plx0Kpw+tfXIPujM/UDDCRQ
 cUSbS9icsbD2IIkrcwUFTK87y/EZziT8mJdoUrV7Ntz+0fgPAaqpj0cKfYguJgkbFrRB0KsSLXz
 iDuQ+jjasgktK0Cw==
X-Received: by 2002:a05:6000:25ca:b0:4ac:7595:6f67 with SMTP id
 ffacd0b85a97d-4ac7595721cmr78969074f8f.40.1796289150111; 
 Thu, 03 Dec 2026 01:12:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b1ebsm81420600f8f.33.2026.12.03.01.12.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 01:12:29 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 3 Dec 2026 09:12:29 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
X-Gerrit-Change-Number: 2403
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2403?usp=email>
X-Gerrit-Commit: da0b73522072c68257ac978d86e9271c126fcd37
References: <gerrit.1796289145000.I59b0fc44e924dd1390bb39cfcce5fa9172165472@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2Mjg5MTQ1MDAwLkk1OWIwZmM0NGU5MjRkZDEzOTBiYjM5Y2ZjY2U1ZmE5MTcyMTY1NDcyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <642df2649a3a4bd06cf83a7b75a8ff3425d6041e-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZ2rk-000000001We-41IH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: socket: print the
 SOCKS control socket's local address
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7771024027189837086=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7771024027189837086==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8sO/0YeI1o0="; charset=UTF-8

--8sO/0YeI1o0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2403?usp=3Demail

to review the following change=2E
=


Change subject: socket: print the SOCKS control socket's local address
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

socket: print=
 the SOCKS control socket's local address

With SOCKS over UDP, --local bin=
ds the control socket to the proxy=2E
linksock_print_addr() looked for a bi=
nd address of the remote's family
instead, so an IPv6 proxy with an IPv4 re=
mote and an IPv6 --local found
none and hit ASSERT(cur)=2E

Use the control=
 socket's family in that case, also for the protocol
shown in the log line=
=2E

Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
Signed-off-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpn/socket=2Ec
1 file c=
hanged, 15 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenv=
pn=2Enet:29418/openvpn refs/changes/03/2403/1

diff --git a/src/openvpn/soc=
ket=2Ec b/src/openvpn/socket=2Ec
index d3411d8=2E=2Ebbc6cf5 100644
--- a/sr=
c/openvpn/socket=2Ec
+++ b/src/openvpn/socket=2Ec
@@ -1189,7 +1189,7 @@
 
 =

 static void
-linksock_print_addr(struct link_socket *sock)
+linksock_prin=
t_addr(const struct link_socket *sock)
 {
     struct gc_arena gc =3D gc_ne=
w();
     const msglvl_t msglevel =3D (sock->mode =3D=3D LS_MODE_TCP_ACCEPT=
_FROM) ? D_INIT_MEDIUM : M_INFO;
@@ -1198,6 +1198,18 @@
     if (sock->bind=
_local)
     {
         sa_family_t ai_family =3D sock->info=2Elsa->actual=
=2Edest=2Eaddr=2Esa=2Esa_family;
+        sa_family_t bound_af =3D sock->in=
fo=2Eaf;
+        /* With SOCKS over UDP the bound socket is the control so=
cket, which
+         * has the proxy's family, not the remote's */
+      =
  if (sock->socks_proxy && sock->info=2Eproto =3D=3D PROTO_UDP)
+        {
=
+            struct openvpn_sockaddr ctrl;
+            socklen_t len =3D s=
izeof(ctrl=2Eaddr);
+            if (getsockname(sock->ctrl_sd, &ctrl=2Eadd=
r=2Esa, &len) =3D=3D 0)
+            {
+                ai_family =3D bound=
_af =3D ctrl=2Eaddr=2Esa=2Esa_family;
+            }
+        }
         /*=
 Socket is always bound on the first matching address,
          * For boun=
d sockets with no remote addr this is the element of
          * the list *=
/
@@ -1210,8 +1222,8 @@
             }
         }
         ASSERT(cur);
-  =
      msg(msglevel, "%s link local (bound): %s",
-            proto2ascii(s=
ock->info=2Eproto, sock->info=2Eaf, true), print_sockaddr(cur->ai_addr, &gc=
));
+        msg(msglevel, "%s link local (bound): %s", proto2ascii(sock->i=
nfo=2Eproto, bound_af, true),
+            print_sockaddr(cur->ai_addr, &gc=
));
     }
     else
     {

-- 
To view, visit https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2403?usp=3Demail
To unsubscribe, or for help writing mail f=
ilters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-M=
essageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-=
Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472
Gerrit-Change-Number: =
2403
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--8sO/0YeI1o0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">socket: print the SOCKS control socket&#39;s local addr=
ess<br><br>With SOCKS over UDP, --local binds the control socket to the pro=
xy=2E<br>linksock_print_addr() looked for a bind address of the remote&#39;=
s family<br>instead, so an IPv6 proxy with an IPv4 remote and an IPv6 --loc=
al found<br>none and hit ASSERT(cur)=2E<br><br>Use the control socket&#39;s=
 family in that case, also for the protocol<br>shown in the log line=2E<br>=
<br>Change-Id: I59b0fc44e924dd1390bb39cfcce5fa9172165472<br>Signed-off-by: =
Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpn/socke=
t=2Ec<br>1 file changed, 15 insertions(+), 3 deletions(-)<br><br></pre><pre=
 class=3D"blocks" style=3D"font-family: monospace,monospace; white-space: p=
re-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
03/2403/1</pre><pre style=3D"font-family: monospace,monospace; white-space:=
 pre-wrap;"><span>diff --git a/src/openvpn/socket=2Ec b/src/openvpn/socket=
=2Ec</span><br><span>index d3411d8=2E=2Ebbc6cf5 100644</span><br><span>--- =
a/src/openvpn/socket=2Ec</span><br><span>+++ b/src/openvpn/socket=2Ec</span=
><br><span>@@ -1189,7 +1189,7 @@</span><br><span> </span><br><span> </span>=
<br><span> static void</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-linksock_print_addr(struct link_socket *sock)</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+linksock_print_addr(const struct link_socket *so=
ck)</span><br><span> {</span><br><span>     struct gc_arena gc =3D gc_new()=
;</span><br><span>     const msglvl_t msglevel =3D (sock-&gt;mode =3D=3D LS=
_MODE_TCP_ACCEPT_FROM) ? D_INIT_MEDIUM : M_INFO;</span><br><span>@@ -1198,6=
 +1198,18 @@</span><br><span>     if (sock-&gt;bind_local)</span><br><span>=
     {</span><br><span>         sa_family_t ai_family =3D sock-&gt;info=2El=
sa-&gt;actual=2Edest=2Eaddr=2Esa=2Esa_family;</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        sa_family_t bound_af =3D sock-&gt;info=2E=
af;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* With =
SOCKS over UDP the bound socket is the control socket, which</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+         * has the proxy&#39;s fam=
ily, not the remote&#39;s */</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+        if (sock-&gt;socks_proxy &amp;&amp; sock-&gt;info=2Eproto =
=3D=3D PROTO_UDP)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            =
struct openvpn_sockaddr ctrl;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+            socklen_t len =3D sizeof(ctrl=2Eaddr);</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+            if (getsockname(sock-&=
gt;ctrl_sd, &amp;ctrl=2Eaddr=2Esa, &amp;len) =3D=3D 0)</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                ai_family =3D bound_af =3D ctr=
l=2Eaddr=2Esa=2Esa_family;</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+            }</span><br><span style=3D"color: hsl(120, 100%, 40%);">=
+        }</span><br><span>         /* Socket is always bound on the first =
matching address,</span><br><span>          * For bound sockets with no rem=
ote addr this is the element of</span><br><span>          * the list */</sp=
an><br><span>@@ -1210,8 +1222,8 @@</span><br><span>             }</span><br=
><span>         }</span><br><span>         ASSERT(cur);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        msg(msglevel, &quot;%s link local=
 (bound): %s&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-  =
          proto2ascii(sock-&gt;info=2Eproto, sock-&gt;info=2Eaf, true), pri=
nt_sockaddr(cur-&gt;ai_addr, &amp;gc));</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        msg(msglevel, &quot;%s link local (bound): %s&q=
uot;, proto2ascii(sock-&gt;info=2Eproto, bound_af, true),</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            print_sockaddr(cur-&gt;ai=
_addr, &amp;gc));</span><br><span>     }</span><br><span>     else</span><b=
r><span>     {</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail">change 2403</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2403?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newchange </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: I59b0fc44e924dd139=
0bb39cfcce5fa9172165472 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2403 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--8sO/0YeI1o0=--


--===============7771024027189837086==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7771024027189837086==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7771024027189837086==--

